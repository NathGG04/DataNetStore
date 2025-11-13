package DAO;

import Controller.Connect;
import Model.Customer;
import java.sql.*;

public class CustomerDao {
    private final Connection conn;
    public CustomerDao() throws Exception {
        this.conn = Connect.kn();
    }
    public void addCustomerWithId(Customer c) throws SQLException {
        String sql = "INSERT INTO customers (customer_id, full_name, email, phone, address, city, district, ward, is_active) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, c.getCustomerId());
            ps.setString(2, c.getFullName());
            ps.setString(3, c.getEmail());
            ps.setString(4, c.getPhone());
            ps.setString(5, c.getAddress());
            ps.setString(6, c.getCity());
            ps.setString(7, c.getDistrict());
            ps.setString(8, c.getWard());
            ps.setBoolean(9, c.isActive());
            ps.executeUpdate();
        }
    }
    public Customer getCustomerById(int id) throws SQLException {
        String sql = "SELECT * FROM customers WHERE customer_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Customer c = new Customer();
                    c.setCustomerId(rs.getInt("customer_id"));
                    c.setFullName(rs.getString("full_name"));
                    c.setEmail(rs.getString("email"));
                    c.setPhone(rs.getString("phone"));
                    c.setAddress(rs.getString("address"));
                    c.setCity(rs.getString("city"));
                    c.setDistrict(rs.getString("district"));
                    c.setWard(rs.getString("ward"));
                    c.setActive(rs.getBoolean("is_active"));
                    return c;
                }
            }
        }
        return null;
    }
} 
 
 
 
 
 
 