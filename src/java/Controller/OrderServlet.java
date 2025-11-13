package Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import org.json.JSONArray;
import org.json.JSONObject;
import java.sql.*;

@WebServlet(name = "OrderServlet", urlPatterns = {"/order"})
public class OrderServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        try {
            StringBuilder sb = new StringBuilder();
            BufferedReader reader = request.getReader();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
            System.out.println("JSON raw: " + sb.toString()); // debug
            JSONObject json = new JSONObject(sb.toString());
            JSONArray cart = json.getJSONArray("cart");
            String paymentMethod = json.has("payment_method") ? json.getString("payment_method") : "";
            JSONObject shippingAddressObj = json.has("shipping_address") ? json.getJSONObject("shipping_address") : null;
            String shippingAddress = "";
            String shippingPhone = "";
            String shippingName = "";
            if (shippingAddressObj != null) {
                shippingAddress =
                    (shippingAddressObj.optString("address", "") + ", " +
                    shippingAddressObj.optString("ward", "") + ", " +
                    shippingAddressObj.optString("district", "") + ", " +
                    shippingAddressObj.optString("city", "")).replaceAll(", +$", "");
                shippingPhone = shippingAddressObj.optString("phone", "");
                shippingName = shippingAddressObj.optString("name", "");
            }
            if (cart.length() == 0) {
                out.print("{\"success\":false,\"message\":\"Giỏ hàng trống!\"}");
                return;
            }
            // Lấy email đăng nhập từ session
            jakarta.servlet.http.HttpSession session = request.getSession(false);
            String userEmail = (session != null) ? (String) session.getAttribute("userEmail") : null;
            int customerId = 0;
            Connection conn = Controller.Connect.kn();
            if (userEmail != null && !userEmail.isEmpty()) {
                // Tìm customer_id theo email
                String findCustomerSql = "SELECT customer_id FROM customers WHERE email = ?";
                PreparedStatement psFind = conn.prepareStatement(findCustomerSql);
                psFind.setString(1, userEmail);
                ResultSet rsFind = psFind.executeQuery();
                if (rsFind.next()) {
                    customerId = rsFind.getInt("customer_id");
                } else {
                    // Nếu chưa có, tự động thêm mới vào customers
                    String insertCustomerSql = "INSERT INTO customers (full_name, email, phone, address, city, district, ward, is_active) VALUES (?, ?, ?, ?, ?, ?, ?, 1)";
                    PreparedStatement psInsert = conn.prepareStatement(insertCustomerSql, Statement.RETURN_GENERATED_KEYS);
                    psInsert.setString(1, shippingName);
                    psInsert.setString(2, userEmail);
                    psInsert.setString(3, shippingPhone);
                    psInsert.setString(4, shippingAddressObj != null ? shippingAddressObj.optString("address", "") : "");
                    psInsert.setString(5, shippingAddressObj != null ? shippingAddressObj.optString("city", "") : "");
                    psInsert.setString(6, shippingAddressObj != null ? shippingAddressObj.optString("district", "") : "");
                    psInsert.setString(7, shippingAddressObj != null ? shippingAddressObj.optString("ward", "") : "");
                    psInsert.executeUpdate();
                    ResultSet rsNew = psInsert.getGeneratedKeys();
                    if (rsNew.next()) customerId = rsNew.getInt(1);
                }
            } else {
                // Nếu không đăng nhập, có thể cho customerId = 0 hoặc xử lý khác
                customerId = 0;
            }
            // Lưu vào bảng orders
            String orderSql = "INSERT INTO orders (order_number, customer_id, subtotal, total_amount, status, payment_status, order_date, payment_method, shipping_address, shipping_phone) VALUES (?, ?, ?, ?, ?, ?, NOW(), ?, ?, ?)";
            PreparedStatement psOrder = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            String orderNumber = "ORD" + System.currentTimeMillis();
            double totalAmount = 0;
            for (int i = 0; i < cart.length(); i++) {
                JSONObject item = cart.getJSONObject(i);
                totalAmount += item.getDouble("price") * item.getInt("quantity");
            }
            psOrder.setString(1, orderNumber);
            psOrder.setInt(2, customerId);
            psOrder.setDouble(3, totalAmount); // subtotal
            psOrder.setDouble(4, totalAmount); // total_amount
            psOrder.setString(5, "pending");
            psOrder.setString(6, "pending");
            psOrder.setString(7, paymentMethod);
            psOrder.setString(8, shippingAddress);
            psOrder.setString(9, shippingPhone);
            psOrder.executeUpdate();
            ResultSet rs = psOrder.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) orderId = rs.getInt(1);
            // Lưu từng sản phẩm vào order_items
            String itemSql = "INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement psItem = conn.prepareStatement(itemSql);
            for (int i = 0; i < cart.length(); i++) {
                JSONObject item = cart.getJSONObject(i);
                psItem.setInt(1, orderId);
                psItem.setInt(2, item.getInt("id"));
                psItem.setInt(3, item.getInt("quantity"));
                psItem.setDouble(4, item.getDouble("price"));
                psItem.setDouble(5, item.getDouble("price") * item.getInt("quantity"));
                psItem.executeUpdate();
            }
            out.print("{\"success\":true,\"order_id\":" + orderId + "}");
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"success\":false,\"message\":\"" + e.getMessage().replace("\"", "'") + "\"}");
        }
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        try {
            StringBuilder sb = new StringBuilder();
            BufferedReader reader = request.getReader();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
            JSONObject json = new JSONObject(sb.toString());
            int orderId = json.getInt("order_id");
            String paymentStatus = json.optString("payment_status", "paid");
            String orderStatus = json.optString("status", "completed");
            String paymentMethod = json.optString("payment_method", "");
            Connection conn = Controller.Connect.kn();
            String sql = "UPDATE orders SET payment_status=?, status=?, payment_method=? WHERE order_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, paymentStatus);
            ps.setString(2, orderStatus);
            ps.setString(3, paymentMethod);
            ps.setInt(4, orderId);
            int updated = ps.executeUpdate();
            if (updated > 0) {
                // Nếu đơn hàng đã thanh toán và xác nhận, trừ số lượng sản phẩm
                if (paymentStatus.equals("paid") && (orderStatus.equals("confirmed") || orderStatus.equals("delivered"))) {
                    String sqlItems = "SELECT product_id, quantity FROM order_items WHERE order_id = ?";
                    PreparedStatement psItems = conn.prepareStatement(sqlItems);
                    psItems.setInt(1, orderId);
                    ResultSet rsItems = psItems.executeQuery();
                    while (rsItems.next()) {
                        int productId = rsItems.getInt("product_id");
                        int qty = rsItems.getInt("quantity");
                        String updateStock = "UPDATE products SET stock_quantity = stock_quantity - ? WHERE product_id = ?";
                        PreparedStatement psUpdate = conn.prepareStatement(updateStock);
                        psUpdate.setInt(1, qty);
                        psUpdate.setInt(2, productId);
                        psUpdate.executeUpdate();
                    }
                }
                out.print("{\"success\":true}");
            } else {
                out.print("{\"success\":false,\"message\":\"Không tìm thấy đơn hàng\"}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"success\":false,\"message\":\"" + e.getMessage().replace("\"", "'") + "\"}");
        }
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
            String orderIdStr = request.getParameter("order_id");
            if (orderIdStr == null || orderIdStr.isEmpty()) {
                out.print("{\"success\":false,\"message\":\"Thiếu order_id\"}");
                return;
            }
            int orderId = Integer.parseInt(orderIdStr);
            Connection conn = Controller.Connect.kn();
            // Lấy customer_id từ order
            int customerId = 0;
            String getCustomerSql = "SELECT customer_id FROM orders WHERE order_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(getCustomerSql)) {
                ps.setInt(1, orderId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) customerId = rs.getInt(1);
                }
            }
            // Xóa đơn hàng (order_items sẽ tự động xóa nhờ ON DELETE CASCADE)
            String sql = "DELETE FROM orders WHERE order_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, orderId);
                int deleted = ps.executeUpdate();
                if (deleted > 0) {
                    // Xóa shopping_cart của customer (nếu muốn xóa toàn bộ giỏ hàng)
                    if (customerId > 0) {
                        String delCart = "DELETE FROM shopping_cart WHERE customer_id = ?";
                        try (PreparedStatement psCart = conn.prepareStatement(delCart)) {
                            psCart.setInt(1, customerId);
                            psCart.executeUpdate();
                        }
                    }
                    out.print("{\"success\":true}");
                } else {
                    out.print("{\"success\":false,\"message\":\"Không tìm thấy đơn hàng\"}");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"success\":false,\"message\":\"" + e.getMessage().replace("\"", "'") + "\"}");
        }
    }
} 