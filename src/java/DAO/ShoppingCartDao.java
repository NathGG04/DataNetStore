package DAO;

import java.sql.*;
import java.util.*;

public class ShoppingCartDao {
    private Connection conn;

    public ShoppingCartDao(Connection conn) {
        this.conn = conn;
    }

    // Thêm hoặc cập nhật sản phẩm vào giỏ hàng
    public void addOrUpdateCartItem(int customerId, int productId, Integer variantId, int quantity) throws SQLException {
        String sql = "INSERT INTO shopping_cart (customer_id, product_id, variant_id, quantity) VALUES (?, ?, ?, ?) " +
                "ON DUPLICATE KEY UPDATE quantity = quantity + VALUES(quantity), updated_at = CURRENT_TIMESTAMP";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setInt(2, productId);
            if (variantId != null) {
                ps.setInt(3, variantId);
            } else {
                ps.setNull(3, Types.INTEGER);
            }
            ps.setInt(4, quantity);
            ps.executeUpdate();
        }
    }

    // Xóa sản phẩm khỏi giỏ hàng
    public void removeCartItem(int customerId, int productId, Integer variantId) throws SQLException {
        String sql = "DELETE FROM shopping_cart WHERE customer_id = ? AND product_id = ? AND (variant_id = ? OR (? IS NULL AND variant_id IS NULL))";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setInt(2, productId);
            if (variantId != null) {
                ps.setInt(3, variantId);
                ps.setInt(4, variantId);
            } else {
                ps.setNull(3, Types.INTEGER);
                ps.setNull(4, Types.INTEGER);
            }
            ps.executeUpdate();
        }
    }

    // Lấy toàn bộ giỏ hàng của user
    public List<Map<String, Object>> getCartByCustomerId(int customerId) throws SQLException {
        String sql = "SELECT * FROM shopping_cart WHERE customer_id = ?";
        List<Map<String, Object>> result = new ArrayList<>();
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            try (ResultSet rs = ps.executeQuery()) {
                ResultSetMetaData meta = rs.getMetaData();
                int colCount = meta.getColumnCount();
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    for (int i = 1; i <= colCount; i++) {
                        row.put(meta.getColumnName(i), rs.getObject(i));
                    }
                    result.add(row);
                }
            }
        }
        return result;
    }

    // Xóa toàn bộ giỏ hàng của user (sau khi đặt hàng thành công)
    public void clearCart(int customerId) throws SQLException {
        String sql = "DELETE FROM shopping_cart WHERE customer_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.executeUpdate();
        }
    }
} 