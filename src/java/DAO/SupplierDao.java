package DAO;
import Controller.Connect;
import java.sql.*;
import java.util.*;
import Model.Supplier;

public class SupplierDao {
    private Connection conn;
    public SupplierDao() throws Exception {
        conn = Connect.kn();
    }
    public List<Supplier> getAllSuppliers() throws SQLException {
        List<Supplier> list = new ArrayList<>();
        String sql = "SELECT * FROM suppliers ORDER BY created_at DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Supplier s = new Supplier();
            s.setSupplierId(rs.getInt("supplier_id"));
            s.setSupplierName(rs.getString("supplier_name"));
            s.setContactPerson(rs.getString("contact_person"));
            s.setEmail(rs.getString("email"));
            s.setPhone(rs.getString("phone"));
            s.setAddress(rs.getString("address"));
            s.setNotes(rs.getString("notes"));
            s.setIsActive(rs.getInt("is_active"));
            s.setCreatedAt(rs.getTimestamp("created_at"));
            list.add(s);
        }
        rs.close();
        ps.close();
        return list;
    }

    public int getSupplierIdByName(String name) throws SQLException {
        String sql = "SELECT supplier_id FROM suppliers WHERE supplier_name = ? LIMIT 1";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, name);
        ResultSet rs = ps.executeQuery();
        int id = -1;
        if (rs.next()) {
            id = rs.getInt("supplier_id");
        }
        rs.close();
        ps.close();
        return id;
    }

    public void insertSupplier(Supplier supplier) throws SQLException {
        String sql = "INSERT INTO suppliers (supplier_name, contact_person, email, phone, address, notes, is_active) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, supplier.getSupplierName());
            ps.setString(2, supplier.getContactPerson());
            ps.setString(3, supplier.getEmail());
            ps.setString(4, supplier.getPhone());
            ps.setString(5, supplier.getAddress());
            ps.setString(6, supplier.getNotes());
            ps.setInt(7, supplier.getIsActive());
            ps.executeUpdate();
        }
    }
} 
 
 
 
 
 
 