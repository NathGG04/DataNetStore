package DAO;

import Controller.Connect;
import java.sql.*;
import Model.ProductImage;
import java.util.ArrayList;
import java.util.List;

public class ProductImageDao {
    private Connection conn;
    public ProductImageDao() throws Exception {
        conn = Connect.kn();
        if (conn == null) throw new SQLException("Không thể kết nối tới CSDL!");
    }
    public void addProductImage(ProductImage img) throws SQLException {
        String sql = "INSERT INTO product_images (product_id, image_url, alt_text, sort_order, is_primary) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, img.getProductId());
            ps.setString(2, img.getImageUrl());
            ps.setString(3, img.getAltText());
            ps.setInt(4, img.getSortOrder());
            ps.setBoolean(5, img.isPrimary());
            ps.executeUpdate();
        }
    }
    // Lấy ảnh đại diện (is_primary=1) theo product_id
    public ProductImage getPrimaryImageByProductId(int productId) throws SQLException {
        String sql = "SELECT * FROM product_images WHERE product_id = ? AND is_primary = 1 LIMIT 1";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ProductImage img = new ProductImage();
                    img.setImageId(rs.getInt("image_id"));
                    img.setProductId(rs.getInt("product_id"));
                    img.setImageUrl(rs.getString("image_url"));
                    img.setAltText(rs.getString("alt_text"));
                    img.setSortOrder(rs.getInt("sort_order"));
                    img.setPrimary(rs.getBoolean("is_primary"));
                    return img;
                }
            }
        }
        return null;
    }
    // Lấy danh sách ảnh phụ (is_primary=0) theo product_id
    public List<ProductImage> getSecondaryImagesByProductId(int productId) throws SQLException {
        List<ProductImage> secondaryImages = new ArrayList<>();
        // Sắp xếp theo sort_order để đảm bảo thứ tự hiển thị
        String sql = "SELECT * FROM product_images WHERE product_id = ? AND is_primary = 0 ORDER BY sort_order ASC";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ProductImage img = new ProductImage();
                    img.setImageId(rs.getInt("image_id"));
                    img.setProductId(rs.getInt("product_id"));
                    img.setImageUrl(rs.getString("image_url"));
                    img.setAltText(rs.getString("alt_text"));
                    img.setSortOrder(rs.getInt("sort_order"));
                    img.setPrimary(rs.getBoolean("is_primary"));
                    secondaryImages.add(img);
                }
            }
        }
        return secondaryImages;
    }
    // Cập nhật ảnh đại diện (is_primary=1) theo product_id
    public void updatePrimaryImage(int productId, String imageUrl, String altText) throws SQLException {
        // Nếu đã có ảnh chính thì update, chưa có thì insert
        String checkSql = "SELECT image_id FROM product_images WHERE product_id = ? AND is_primary = 1 LIMIT 1";
        try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
            checkPs.setInt(1, productId);
            try (ResultSet rs = checkPs.executeQuery()) {
                if (rs.next()) {
                    // Đã có, update
                    int imageId = rs.getInt("image_id");
                    String updateSql = "UPDATE product_images SET image_url = ?, alt_text = ? WHERE image_id = ?";
                    try (PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
                        updatePs.setString(1, imageUrl);
                        updatePs.setString(2, altText);
                        updatePs.setInt(3, imageId);
                        updatePs.executeUpdate();
                    }
                } else {
                    // Chưa có, insert mới
                    String insertSql = "INSERT INTO product_images (product_id, image_url, alt_text, sort_order, is_primary) VALUES (?, ?, ?, 0, 1)";
                    try (PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
                        insertPs.setInt(1, productId);
                        insertPs.setString(2, imageUrl);
                        insertPs.setString(3, altText);
                        insertPs.executeUpdate();
                    }
                }
            }
        }
    }
} 