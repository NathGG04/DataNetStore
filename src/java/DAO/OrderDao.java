package DAO;

import Controller.Connect;
import Model.Order;
import java.sql.*;
import java.util.*;

public class OrderDao {
    private Connection conn;

    public OrderDao() {
        try {
            conn = Connect.kn(); // Đổi từ connect thành Connect (viết hoa đúng class name)
            if (conn == null) {
                System.err.println("Không thể kết nối đến cơ sở dữ liệu trong OrderDao.");
            }
        } catch (Exception e) {
            System.err.println("Lỗi khi khởi tạo OrderDao: " + e.getMessage());
            e.printStackTrace();
        }
    }
// DAO/OrderDao.java
// DAO/OrderDao.java (Sửa đổi trong phương thức updateOrderStatus)
public boolean updateOrderStatus(int orderId, String newStatus) throws Exception {
    String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
    try (Connection conn = Connect.kn();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        // Gán tham số
        ps.setString(1, newStatus);
        ps.setInt(2, orderId);
        
        System.out.println("DEBUG: Executing SQL: " + sql + " with ID=" + orderId + ", Status=" + newStatus); // In lệnh SQL để kiểm tra
        
        int result = ps.executeUpdate();
        return result > 0;
    } catch (Exception e) {
        // IN LỖI CHI TIẾT ĐỂ XÁC ĐỊNH NGUYÊN NHÂN TỪ DB
        System.err.println("!!! LỖI CẬP NHẬT TRẠNG THÁI ĐƠN HÀNG !!!");
        e.printStackTrace();
        throw e; // Ném lại lỗi để Servlet bắt
    }
}


    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_date DESC";
        if (conn == null) return list;

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Order o = new Order(
                    rs.getInt("order_id"),
                    rs.getString("order_number"),
                    rs.getInt("customer_id"),
                    rs.getDouble("subtotal"),
                    rs.getDouble("shipping_fee"),
                    rs.getDouble("discount_amount"),
                    rs.getDouble("total_amount"),
                    rs.getString("status"),
                    rs.getString("payment_status"),
                    rs.getString("payment_method"),
                    rs.getString("shipping_address"),
                    rs.getString("shipping_phone"),
                    rs.getDate("order_date"),
                    rs.getDate("delivery_date"),
                    rs.getString("notes")
                );
                list.add(o);
            }
        } catch (SQLException e) {
            System.err.println("Lỗi trong getAllOrders: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public Map<String, Double> getRevenueByDate() {
        Map<String, Double> revenueMap = new LinkedHashMap<>();
        String sql = "SELECT DATE(order_date) AS date, SUM(total_amount) AS revenue " +
                     "FROM orders WHERE payment_status = 'paid' GROUP BY DATE(order_date) ORDER BY DATE(order_date)";
        if (conn == null) return revenueMap;

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                revenueMap.put(rs.getString("date"), rs.getDouble("revenue"));
            }
        } catch (SQLException e) {
            System.err.println("Lỗi trong getRevenueByDate: " + e.getMessage());
            e.printStackTrace();
        }
        return revenueMap;
    }

    public int countAllOrders() {
        String sql = "SELECT COUNT(*) FROM orders";
        if (conn == null) return 0;

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("Lỗi trong countAllOrders: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    public int countSuccessfulOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE status = 'Delivered'";
        if (conn == null) return 0;

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("Lỗi trong countSuccessfulOrders: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    public int countFailedOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE status = 'Failed'";
        if (conn == null) return 0;

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("Lỗi trong countFailedOrders: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    public Order getOrderById(int orderId) {
        String sql = "SELECT * FROM orders WHERE order_id = ?";
        if (conn == null) return null;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Order(
                        rs.getInt("order_id"),
                        rs.getString("order_number"),
                        rs.getInt("customer_id"),
                        rs.getDouble("subtotal"),
                        rs.getDouble("shipping_fee"),
                        rs.getDouble("discount_amount"),
                        rs.getDouble("total_amount"),
                        rs.getString("status"),
                        rs.getString("payment_status"),
                        rs.getString("payment_method"),
                        rs.getString("shipping_address"),
                        rs.getString("shipping_phone"),
                        rs.getDate("order_date"),
                        rs.getDate("delivery_date"),
                        rs.getString("notes")
                    );
                }
            }
        } catch (SQLException e) {
            System.err.println("Lỗi trong getOrderById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public List<Model.Product> getProductsInOrder(int orderId) {
        List<Model.Product> list = new ArrayList<>();
        String sql = "SELECT p.*, oi.quantity as order_quantity, oi.unit_price as order_unit_price FROM order_items oi JOIN products p ON oi.product_id = p.product_id WHERE oi.order_id = ?";
        if (conn == null) return list;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Model.Product p = new Model.Product();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setDescription(rs.getString("description"));
                    p.setPrice(rs.getBigDecimal("order_unit_price"));
                    p.setStockQuantity(rs.getInt("order_quantity"));
                    // ... có thể bổ sung các trường khác nếu cần
                    list.add(p);
                }
            }
        } catch (SQLException e) {
            System.err.println("Lỗi trong getProductsInOrder: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }
}
