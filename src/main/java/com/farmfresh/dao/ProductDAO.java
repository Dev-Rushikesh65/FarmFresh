package com.farmfresh.dao;

import com.farmfresh.model.Product;
import com.farmfresh.model.Farmer;
import com.farmfresh.model.User;
import com.farmfresh.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    // Fetch all products with farmer details
    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, f.farm_name, f.location, u.name AS farmer_name " +
                     "FROM products p " +
                     "JOIN farmers f ON p.farmer_id = f.id " +
                     "JOIN users u ON f.user_id = u.id " +
                     "ORDER BY p.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                list.add(mapResultSetToProduct(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Fetch products by category
    public List<Product> getProductsByCategory(String category) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, f.farm_name, f.location, u.name AS farmer_name " +
                     "FROM products p " +
                     "JOIN farmers f ON p.farmer_id = f.id " +
                     "JOIN users u ON f.user_id = u.id " +
                     "WHERE p.category = ? " +
                     "ORDER BY p.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, category);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToProduct(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Fetch products belonging to a specific farmer
    public List<Product> getProductsByFarmer(long farmerId) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, f.farm_name, f.location, u.name AS farmer_name " +
                     "FROM products p " +
                     "JOIN farmers f ON p.farmer_id = f.id " +
                     "JOIN users u ON f.user_id = u.id " +
                     "WHERE p.farmer_id = ? " +
                     "ORDER BY p.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, farmerId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToProduct(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Fetch a single product by ID
    public Product getProductById(long id) {
        String sql = "SELECT p.*, f.farm_name, f.location, u.name AS farmer_name " +
                     "FROM products p " +
                     "JOIN farmers f ON p.farmer_id = f.id " +
                     "JOIN users u ON f.user_id = u.id " +
                     "WHERE p.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToProduct(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Add a new product
    public boolean addProduct(Product product) {
        String sql = "INSERT INTO products (product_name, category, price, quantity, image_url, description, farmer_id) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, product.getProductName());
            ps.setString(2, product.getCategory());
            ps.setDouble(3, product.getPrice());
            ps.setInt(4, product.getQuantity());
            ps.setString(5, product.getImageUrl());
            ps.setString(6, product.getDescription());
            ps.setLong(7, product.getFarmer().getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Update product details
    public boolean updateProduct(Product product) {
        String sql = "UPDATE products SET product_name = ?, category = ?, price = ?, quantity = ?, image_url = ?, description = ? " +
                     "WHERE id = ? AND farmer_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, product.getProductName());
            ps.setString(2, product.getCategory());
            ps.setDouble(3, product.getPrice());
            ps.setInt(4, product.getQuantity());
            ps.setString(5, product.getImageUrl());
            ps.setString(6, product.getDescription());
            ps.setLong(7, product.getId());
            ps.setLong(8, product.getFarmer().getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Delete a product
    public boolean deleteProduct(long id, long farmerId) {
        String sql = "DELETE FROM products WHERE id = ? AND farmer_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, id);
            ps.setLong(2, farmerId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Map a database result row to a Product model object
    private Product mapResultSetToProduct(ResultSet rs) throws SQLException {
        User user = new User();
        user.setName(rs.getString("farmer_name"));

        Farmer farmer = new Farmer();
        farmer.setId(rs.getLong("farmer_id"));
        farmer.setFarmName(rs.getString("farm_name"));
        farmer.setLocation(rs.getString("location"));
        farmer.setUser(user);

        Product product = new Product();
        product.setId(rs.getLong("id"));
        product.setProductName(rs.getString("product_name"));
        product.setCategory(rs.getString("category"));
        product.setPrice(rs.getDouble("price"));
        product.setQuantity(rs.getInt("quantity"));
        product.setImageUrl(rs.getString("image_url"));
        product.setDescription(rs.getString("description"));
        product.setFarmer(farmer);

        return product;
    }
}
