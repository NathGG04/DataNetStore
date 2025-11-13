/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;
import Controller.Connect;
import Model.Brands;
import java.sql.*;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 *
 * @author nathv
 */
public class BrandDao {
    private Connection conn;

    public BrandDao() throws Exception {
        conn = Connect.kn(); // Hàm kết nối từ lớp Connect.java
    }

     public List<Brands> getBrandsByIds(List<Integer> brandIds) throws SQLException {
        List<Brands> brands = new ArrayList<>();
        if (brandIds == null || brandIds.isEmpty()) {
            return brands;
        }

        Set<Integer> uniqueIds = new LinkedHashSet<>(brandIds);
        StringBuilder placeholders = new StringBuilder();
        for (int i = 0; i < uniqueIds.size(); i++) {
            placeholders.append("?");
            if (i < uniqueIds.size() - 1) {
                placeholders.append(",");
            }
        }

        String sql = "SELECT * FROM brands WHERE brand_id IN (" + placeholders + ")";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            int index = 1;
            for (Integer id : uniqueIds) {
                ps.setInt(index++, id);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Brands brand = new Brands();
                    brand.setBrandId(rs.getInt("brand_id"));
                    brand.setBrandName(rs.getString("brand_name"));
                    brand.setDescription(rs.getString("description"));
                    brand.setLogoUrl(rs.getString("logo_url"));
                    brand.setCountryOrigin(rs.getString("country_origin"));
                    brand.setActive(rs.getBoolean("is_active"));
                    brand.setCreatedAt(rs.getTimestamp("created_at"));
                    brands.add(brand);
                }
            }
        }

        return brands;
    }
    // Lấy danh sách tất cả thương hiệu
    public List<Brands> getAllBrands() {
        List<Brands> list = new ArrayList<>();
        String sql = "SELECT * FROM brands ORDER BY brand_id DESC";
        try (Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Brands b = new Brands();
                b.setBrandId(rs.getInt("brand_id"));
                b.setBrandName(rs.getString("brand_name"));
                b.setDescription(rs.getString("description"));
                b.setLogoUrl(rs.getString("logo_url"));
                b.setCountryOrigin(rs.getString("country_origin"));
                b.setActive(rs.getBoolean("is_active"));
                b.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(b);
            }
        } catch (SQLException e) {
            System.err.println("Get brands failed: " + e.getMessage());
        }
        return list;
    }
    public boolean insertBrand(Brands brand) {
    String sql = "INSERT INTO brands (brand_name, description, logo_url, country_origin, is_active, created_at) VALUES (?, ?, ?, ?, ?, ?)";
    try (PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, brand.getBrandName());
        ps.setString(2, brand.getDescription());
        ps.setString(3, brand.getLogoUrl());
        ps.setString(4, brand.getCountryOrigin());
        ps.setBoolean(5, brand.isActive());
        ps.setTimestamp(6, brand.getCreatedAt());
        return ps.executeUpdate() > 0;
    } catch (SQLException e) {
        System.err.println("Thêm brand lỗi: " + e.getMessage());
        return false;
    }
}

    public int getBrandIdByName(String name) throws SQLException {
        String sql = "SELECT brand_id FROM brands WHERE brand_name = ? LIMIT 1";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, name);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("brand_id");
                }
            }
        }
        return -1;
    }

    public int addBrandReturnId(Brands brand) throws SQLException {
        String sql = "INSERT INTO brands (brand_name, description, logo_url, country_origin, is_active, created_at) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, brand.getBrandName());
            ps.setString(2, brand.getDescription());
            ps.setString(3, brand.getLogoUrl());
            ps.setString(4, brand.getCountryOrigin());
            ps.setBoolean(5, brand.isActive());
            ps.setTimestamp(6, brand.getCreatedAt());
            int affectedRows = ps.executeUpdate();
            if (affectedRows == 0) throw new SQLException("Creating brand failed, no rows affected.");
            try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1);
                } else {
                    throw new SQLException("Creating brand failed, no ID obtained.");
                }
            }
        }
    }
}
