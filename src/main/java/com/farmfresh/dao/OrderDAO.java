package com.farmfresh.dao;

import com.farmfresh.model.Order;
import com.farmfresh.model.Buyer;
import com.farmfresh.model.Product;
import com.farmfresh.model.Farmer;
import com.farmfresh.model.User;
import com.farmfresh.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    // Place order for all items in the cart (using a Transaction)
    public boolean placeOrder(long buyerId, String paymentMethod) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Begin Transaction

            // 1. Fetch all cart items for the buyer
            String fetchCartSql = "SELECT c.quantity AS cart_qty, p.id AS product_id, p.price, p.quantity AS stock_qty, p.product_name " +
                                  "FROM cart c JOIN products p ON c.product_id = p.id WHERE c.buyer_id = ?";
            
            List<CartItemTemp> cartItems = new ArrayList<>();
            try (PreparedStatement psCart = conn.prepareStatement(fetchCartSql)) {
                psCart.setLong(1, buyerId);
                try (ResultSet rs = psCart.executeQuery()) {
                    while (rs.next()) {
                        CartItemTemp item = new CartItemTemp();
                        item.productId = rs.getLong("product_id");
                        item.productName = rs.getString("product_name");
                        item.price = rs.getDouble("price");
                        item.cartQty = rs.getInt("cart_qty");
                        item.stockQty = rs.getInt("stock_qty");
                        cartItems.add(item);
                    }
                }
            }

            if (cartItems.isEmpty()) {
                conn.rollback();
                return false; // Cart is empty
            }

            // 2. Process each cart item
            for (CartItemTemp item : cartItems) {
                // Verify stock availability
                if (item.cartQty > item.stockQty) {
                    System.err.println("Insufficient stock for product: " + item.productName);
                    conn.rollback();
                    return false; // Insufficient stock, abort order placement
                }

                double totalPrice = item.cartQty * item.price;

                // 2a. Insert into orders table
                String orderSql = "INSERT INTO orders (quantity, total_price, status, buyer_id, product_id) VALUES (?, ?, 'Pending', ?, ?)";
                long orderId = -1;
                try (PreparedStatement psOrder = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS)) {
                    psOrder.setInt(1, item.cartQty);
                    psOrder.setDouble(2, totalPrice);
                    psOrder.setLong(3, buyerId);
                    psOrder.setLong(4, item.productId);
                    psOrder.executeUpdate();

                    try (ResultSet rs = psOrder.getGeneratedKeys()) {
                        if (rs.next()) {
                            orderId = rs.getLong(1);
                        }
                    }
                }

                if (orderId == -1) {
                    conn.rollback();
                    return false;
                }

                // 2b. Insert into payments table
                String paymentSql = "INSERT INTO payments (amount, payment_method, payment_status, order_id) VALUES (?, ?, 'Success', ?)";
                try (PreparedStatement psPayment = conn.prepareStatement(paymentSql)) {
                    psPayment.setDouble(1, totalPrice);
                    psPayment.setString(2, paymentMethod);
                    psPayment.setLong(3, orderId);
                    psPayment.executeUpdate();
                }

                // 2c. Decrement product stock
                String updateStockSql = "UPDATE products SET quantity = ? WHERE id = ?";
                try (PreparedStatement psStock = conn.prepareStatement(updateStockSql)) {
                    psStock.setInt(1, item.stockQty - item.cartQty);
                    psStock.setLong(2, item.productId);
                    psStock.executeUpdate();
                }
            }

            // 3. Clear buyer's cart
            String clearCartSql = "DELETE FROM cart WHERE buyer_id = ?";
            try (PreparedStatement psClear = conn.prepareStatement(clearCartSql)) {
                psClear.setLong(1, buyerId);
                psClear.executeUpdate();
            }

            conn.commit(); // Commit Transaction
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
        return false;
    }

    // Fetch orders placed by a specific buyer
    public List<Order> getOrdersByBuyer(long buyerId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.*, p.product_name, p.price, p.image_url " +
                     "FROM orders o JOIN products p ON o.product_id = p.id " +
                     "WHERE o.buyer_id = ? ORDER BY o.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, buyerId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product product = new Product();
                    product.setId(rs.getLong("product_id"));
                    product.setProductName(rs.getString("product_name"));
                    product.setPrice(rs.getDouble("price"));
                    product.setImageUrl(rs.getString("image_url"));

                    Buyer buyer = new Buyer();
                    buyer.setId(rs.getLong("buyer_id"));

                    Order order = new Order();
                    order.setId(rs.getLong("id"));
                    order.setQuantity(rs.getInt("quantity"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setProduct(product);
                    order.setBuyer(buyer);

                    list.add(order);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Fetch incoming orders for a specific farmer's products
    public List<Order> getOrdersByFarmer(long farmerId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.*, p.product_name, p.price, p.image_url, u.name AS buyer_name, b.company_name " +
                     "FROM orders o " +
                     "JOIN products p ON o.product_id = p.id " +
                     "JOIN buyers b ON o.buyer_id = b.id " +
                     "JOIN users u ON b.user_id = u.id " +
                     "WHERE p.farmer_id = ? ORDER BY o.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, farmerId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product product = new Product();
                    product.setId(rs.getLong("product_id"));
                    product.setProductName(rs.getString("product_name"));
                    product.setPrice(rs.getDouble("price"));
                    product.setImageUrl(rs.getString("image_url"));

                    User user = new User();
                    user.setName(rs.getString("buyer_name"));

                    Buyer buyer = new Buyer();
                    buyer.setId(rs.getLong("buyer_id"));
                    buyer.setCompanyName(rs.getString("company_name"));
                    buyer.setUser(user);

                    Order order = new Order();
                    order.setId(rs.getLong("id"));
                    order.setQuantity(rs.getInt("quantity"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setProduct(product);
                    order.setBuyer(buyer);

                    list.add(order);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Update order status (Dispatched, Delivered, Cancelled)
    public boolean updateOrderStatus(long orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setLong(2, orderId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Internal helper class to represent a temp cart item for transactional calculations
    private static class CartItemTemp {
        long productId;
        String productName;
        double price;
        int cartQty;
        int stockQty;
    }
}
