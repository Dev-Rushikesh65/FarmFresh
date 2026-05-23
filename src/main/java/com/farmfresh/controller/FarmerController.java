package com.farmfresh.controller;

import com.farmfresh.dao.ProductDAO;
import com.farmfresh.dao.OrderDAO;
import com.farmfresh.model.Farmer;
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
@RequestMapping("/farmer")
public class FarmerController {

    private final ProductDAO productDAO = new ProductDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    // GET /farmer/dashboard -> Load stats, catalog, and orders
    @RequestMapping(value = "/dashboard", method = RequestMethod.GET)
    public String showDashboard(
            @RequestParam(value = "tab", defaultValue = "stats") String tab,
            HttpSession session,
            Model model) {

        Farmer farmer = (Farmer) session.getAttribute("farmer");
        if (farmer == null) {
            return "redirect:/login";
        }

        // Fetch products and orders
        List<Product> products = productDAO.getProductsByFarmer(farmer.getId());
        List<Order> orders = orderDAO.getOrdersByFarmer(farmer.getId());

        // Calculate statistics
        double totalSales = 0;
        int activeProducts = products.size();
        int pendingOrders = 0;
        int completedOrders = 0;

        for (Order order : orders) {
            if ("Delivered".equalsIgnoreCase(order.getStatus())) {
                totalSales += order.getTotalPrice();
                completedOrders++;
            } else if ("Pending".equalsIgnoreCase(order.getStatus()) || "Dispatched".equalsIgnoreCase(order.getStatus())) {
                pendingOrders++;
            }
        }

        // Model attributes
        model.addAttribute("products", products);
        model.addAttribute("orders", orders);
        model.addAttribute("totalSales", totalSales);
        model.addAttribute("activeProducts", activeProducts);
        model.addAttribute("pendingOrders", pendingOrders);
        model.addAttribute("completedOrders", completedOrders);
        model.addAttribute("activeTab", tab);

        return "farmerDashboard";
    }

    // POST /farmer/product/add -> Add product to catalog
    @RequestMapping(value = "/product/add", method = RequestMethod.POST)
    public String addProduct(
            @RequestParam("productName") String productName,
            @RequestParam("category") String category,
            @RequestParam("price") double price,
            @RequestParam("quantity") int quantity,
            @RequestParam("imageUrl") String imageUrl,
            @RequestParam("description") String description,
            HttpSession session) {

        Farmer farmer = (Farmer) session.getAttribute("farmer");
        if (farmer == null) {
            return "redirect:/login";
        }

        Product product = new Product();
        product.setProductName(productName);
        product.setCategory(category);
        product.setPrice(price);
        product.setQuantity(quantity);
        product.setImageUrl(imageUrl);
        product.setDescription(description);
        product.setFarmer(farmer);

        productDAO.addProduct(product);

        return "redirect:/farmer/dashboard?tab=catalog&prodAdded=true";
    }

    // POST /farmer/product/update -> Update product listing
    @RequestMapping(value = "/product/update", method = RequestMethod.POST)
    public String updateProduct(
            @RequestParam("productId") long productId,
            @RequestParam("productName") String productName,
            @RequestParam("category") String category,
            @RequestParam("price") double price,
            @RequestParam("quantity") int quantity,
            @RequestParam("imageUrl") String imageUrl,
            @RequestParam("description") String description,
            HttpSession session) {

        Farmer farmer = (Farmer) session.getAttribute("farmer");
        if (farmer == null) {
            return "redirect:/login";
        }

        Product product = new Product();
        product.setId(productId);
        product.setProductName(productName);
        product.setCategory(category);
        product.setPrice(price);
        product.setQuantity(quantity);
        product.setImageUrl(imageUrl);
        product.setDescription(description);
        product.setFarmer(farmer);

        productDAO.updateProduct(product);

        return "redirect:/farmer/dashboard?tab=catalog&prodUpdated=true";
    }

    // POST /farmer/product/delete -> Delete product
    @RequestMapping(value = "/product/delete", method = RequestMethod.POST)
    public String deleteProduct(
            @RequestParam("productId") long productId,
            HttpSession session) {

        Farmer farmer = (Farmer) session.getAttribute("farmer");
        if (farmer == null) {
            return "redirect:/login";
        }

        productDAO.deleteProduct(productId, farmer.getId());

        return "redirect:/farmer/dashboard?tab=catalog&prodDeleted=true";
    }

    // POST /farmer/order/status -> Update status of a received order
    @RequestMapping(value = "/order/status", method = RequestMethod.POST)
    public String updateOrderStatus(
            @RequestParam("orderId") long orderId,
            @RequestParam("status") String status,
            HttpSession session) {

        Farmer farmer = (Farmer) session.getAttribute("farmer");
        if (farmer == null) {
            return "redirect:/login";
        }

        orderDAO.updateOrderStatus(orderId, status);

        return "redirect:/farmer/dashboard?tab=orders&orderUpdated=true";
    }
}
