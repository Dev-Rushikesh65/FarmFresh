package com.farmfresh.dao;

import com.farmfresh.model.Cart;
import com.farmfresh.model.Buyer;
import com.farmfresh.model.Product;
import com.farmfresh.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    // Fetch all cart items for a buyer
    public List<Cart> getCartByBuyer(long buyerId) {
        List<Cart> list = new ArrayList<>();
        String sql = "SELECT c.*, p.product_name, p.price, p.image_url, p.quantity AS stock_qty " +
                     "FROM cart c JOIN products p ON c.product_id = p.id " +
                     "WHERE c.buyer_id = ? ORDER BY c.id DESC";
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
                    product.setQuantity(rs.getInt("stock_qty")); // Available stock

                    Buyer buyer = new Buyer();
                    buyer.setId(rs.getLong("buyer_id"));

                    Cart cart = new Cart();
                    cart.setId(rs.getLong("id"));
                    cart.setQuantity(rs.getInt("quantity"));
                    cart.setBuyer(buyer);
                    cart.setProduct(product);

                    list.add(cart);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Add product to cart (or increment quantity if it exists)
    public boolean addToCart(long buyerId, long productId, int quantity) {
        // Check if item already exists in buyer's cart
        String checkSql = "SELECT id, quantity FROM cart WHERE buyer_id = ? AND product_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement psCheck = conn.prepareStatement(checkSql)) {
            
            psCheck.setLong(1, buyerId);
            psCheck.setLong(2, productId);
            
            try (ResultSet rs = psCheck.executeQuery()) {
                if (rs.next()) {
                    // Update quantity
                    long cartId = rs.getLong("id");
                    int newQty = rs.getInt("quantity") + quantity;
                    return updateQuantity(cartId, newQty);
                } else {
                    // Insert new cart item
                    String insertSql = "INSERT INTO cart (buyer_id, product_id, quantity) VALUES (?, ?, ?)";
                    try (PreparedStatement psInsert = conn.prepareStatement(insertSql)) {
                        psInsert.setLong(1, buyerId);
                        psInsert.setLong(2, productId);
                        psInsert.setInt(3, quantity);
                        return psInsert.executeUpdate() > 0;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Update quantity of a specific cart item
    public boolean updateQuantity(long cartId, int quantity) {
        String sql = "UPDATE cart SET quantity = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, quantity);
            ps.setLong(2, cartId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Remove a single product from cart
    public boolean removeFromCart(long cartId) {
        String sql = "DELETE FROM cart WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, cartId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Clear all items in buyer's cart
    public boolean clearCart(long buyerId) {
        String sql = "DELETE FROM cart WHERE buyer_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, buyerId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
