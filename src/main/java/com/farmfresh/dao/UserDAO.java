package com.farmfresh.dao;

import com.farmfresh.model.User;
import com.farmfresh.model.Buyer;
import com.farmfresh.model.Farmer;
import com.farmfresh.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class UserDAO {

    // Classic method called by the legacy servlet
    public boolean buyerLogin(String email, String password) {
        User user = login(email, password);
        return user != null && "buyer".equals(user.getRole());
    }

    // Generic login method returning the full User object
    public User login(String email, String password) {
        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, email);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(rs.getString("password"));
                    user.setRole(rs.getString("role"));
                    return user;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Check if an email already exists
    public boolean emailExists(String email) {
        String sql = "SELECT 1 FROM users WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Register Buyer inside a Transaction
    public boolean registerBuyer(User user, String companyName) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Begin Transaction

            // 1. Insert User
            String userSql = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, 'buyer')";
            int userId = -1;
            try (PreparedStatement ps = conn.prepareStatement(userSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setString(1, user.getName());
                ps.setString(2, user.getEmail());
                ps.setString(3, user.getPassword());
                ps.executeUpdate();
                
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        userId = rs.getInt(1);
                    }
                }
            }

            if (userId == -1) {
                conn.rollback();
                return false;
            }

            // 2. Insert Buyer
            String buyerSql = "INSERT INTO buyers (company_name, user_id) VALUES (?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(buyerSql)) {
                ps.setString(1, companyName);
                ps.setInt(2, userId);
                ps.executeUpdate();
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

    // Register Farmer inside a Transaction
    public boolean registerFarmer(User user, String farmName, String location, String experience) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Begin Transaction

            // 1. Insert User
            String userSql = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, 'farmer')";
            int userId = -1;
            try (PreparedStatement ps = conn.prepareStatement(userSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setString(1, user.getName());
                ps.setString(2, user.getEmail());
                ps.setString(3, user.getPassword());
                ps.executeUpdate();
                
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        userId = rs.getInt(1);
                    }
                }
            }

            if (userId == -1) {
                conn.rollback();
                return false;
            }

            // 2. Insert Farmer
            String farmerSql = "INSERT INTO farmers (farm_name, location, experience, user_id) VALUES (?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(farmerSql)) {
                ps.setString(1, farmName);
                ps.setString(2, location);
                ps.setString(3, experience);
                ps.setInt(4, userId);
                ps.executeUpdate();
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

    // Fetch Buyer details by User ID
    public Buyer getBuyerByUserId(int userId) {
        String sql = "SELECT b.id AS buyer_id, b.company_name, u.id AS user_id, u.name, u.email, u.role " +
                     "FROM buyers b JOIN users u ON b.user_id = u.id WHERE u.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("user_id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));

                    Buyer buyer = new Buyer();
                    buyer.setId(rs.getLong("buyer_id"));
                    buyer.setCompanyName(rs.getString("company_name"));
                    buyer.setUser(user);
                    return buyer;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Fetch Farmer details by User ID
    public Farmer getFarmerByUserId(int userId) {
        String sql = "SELECT f.id AS farmer_id, f.farm_name, f.location, f.experience, u.id AS user_id, u.name, u.email, u.role " +
                     "FROM farmers f JOIN users u ON f.user_id = u.id WHERE u.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("user_id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));

                    Farmer farmer = new Farmer();
                    farmer.setId(rs.getLong("farmer_id"));
                    farmer.setFarmName(rs.getString("farm_name"));
                    farmer.setLocation(rs.getString("location"));
                    farmer.setExperience(rs.getString("experience"));
                    farmer.setUser(user);
                    return farmer;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
