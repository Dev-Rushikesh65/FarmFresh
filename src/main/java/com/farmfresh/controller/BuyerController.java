package com.farmfresh.controller;

import com.farmfresh.dao.ProductDAO;
import com.farmfresh.dao.CartDAO;
import com.farmfresh.dao.OrderDAO;
import com.farmfresh.model.Buyer;
import com.farmfresh.model.Cart;
import com.farmfresh.model.Product;
import com.farmfresh.model.Order;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/buyer")
public class BuyerController {

    private final ProductDAO productDAO = new ProductDAO();
    private final CartDAO cartDAO = new CartDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    // GET /buyer/dashboard -> Premium Dashboard with Markets, Cart, and Order History
    @RequestMapping(value = "/dashboard", method = RequestMethod.GET)
    public String showDashboard(
            @RequestParam(value = "category", required = false) String category,
            @RequestParam(value = "tab", defaultValue = "market") String tab,
            HttpSession session,
            Model model) {

        Buyer buyer = (Buyer) session.getAttribute("buyer");
        if (buyer == null) {
            return "redirect:/login";
        }

        // Fetch products based on category filter
        List<Product> products;
        if (category == null || category.isEmpty() || "All".equalsIgnoreCase(category)) {
            products = productDAO.getAllProducts();
        } else {
            products = productDAO.getProductsByCategory(category);
        }

        // Fetch Cart items and calculate total
        List<Cart> cartItems = cartDAO.getCartByBuyer(buyer.getId());
        double cartTotal = 0;
        for (Cart item : cartItems) {
            cartTotal += item.getQuantity() * item.getProduct().getPrice();
        }

        // Fetch Orders placed by this buyer
        List<Order> orders = orderDAO.getOrdersByBuyer(buyer.getId());

        // Model attributes
        model.addAttribute("products", products);
        model.addAttribute("cartItems", cartItems);
        model.addAttribute("cartTotal", cartTotal);
        model.addAttribute("orders", orders);
        model.addAttribute("activeCategory", category == null ? "All" : category);
        model.addAttribute("activeTab", tab);

        return "buyerDashboard";
    }

    // POST /buyer/cart/add -> Add product to cart
    @RequestMapping(value = "/cart/add", method = RequestMethod.POST)
    public String addToCart(
            @RequestParam("productId") long productId,
            @RequestParam("quantity") int quantity,
            HttpSession session) {

        Buyer buyer = (Buyer) session.getAttribute("buyer");
        if (buyer == null) {
            return "redirect:/login";
        }

        cartDAO.addToCart(buyer.getId(), productId, quantity);
        return "redirect:/buyer/dashboard?tab=market&added=true";
    }

    // POST /buyer/cart/update -> Update cart quantity
    @RequestMapping(value = "/cart/update", method = RequestMethod.POST)
    public String updateCartQuantity(
            @RequestParam("cartId") long cartId,
            @RequestParam("quantity") int quantity,
            HttpSession session) {

        Buyer buyer = (Buyer) session.getAttribute("buyer");
        if (buyer == null) {
            return "redirect:/login";
        }

        cartDAO.updateQuantity(cartId, quantity);
        return "redirect:/buyer/dashboard?tab=cart";
    }

    // POST /buyer/cart/remove -> Remove product from cart
    @RequestMapping(value = "/cart/remove", method = RequestMethod.POST)
    public String removeFromCart(
            @RequestParam("cartId") long cartId,
            HttpSession session) {

        Buyer buyer = (Buyer) session.getAttribute("buyer");
        if (buyer == null) {
            return "redirect:/login";
        }

        cartDAO.removeFromCart(cartId);
        return "redirect:/buyer/dashboard?tab=cart";
    }

    // POST /buyer/checkout -> Place order & clear cart
    @RequestMapping(value = "/checkout", method = RequestMethod.POST)
    public String checkout(
            @RequestParam("paymentMethod") String paymentMethod,
            HttpSession session) {

        Buyer buyer = (Buyer) session.getAttribute("buyer");
        if (buyer == null) {
            return "redirect:/login";
        }

        boolean success = orderDAO.placeOrder(buyer.getId(), paymentMethod);
        if (success) {
            return "redirect:/buyer/dashboard?tab=orders&orderSuccess=true";
        } else {
            return "redirect:/buyer/dashboard?tab=cart&orderError=true";
        }
    }
}
