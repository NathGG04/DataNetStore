package Controller;

import DAO.ShoppingCartDao;
import Controller.Connect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.Connection;
import java.util.*;

@WebServlet("/shoppingcart")
public class ShoppingCartServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Thêm/cập nhật sản phẩm vào giỏ hàng
        resp.setContentType("application/json;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        try {
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute("userEmail") == null || session.getAttribute("userId") == null) {
                resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                out.print("{\"error\":\"Chưa đăng nhập\"}");
                return;
            }
            // Đã xóa đoạn debug đọc body thủ công để getParameter hoạt động đúng
            String productIdStr = req.getParameter("productId");
            String quantityStr = req.getParameter("quantity");
            System.out.println("DEBUG: productId=" + productIdStr + ", quantity=" + quantityStr);
            if (productIdStr == null || productIdStr.trim().isEmpty() ||
                quantityStr == null || quantityStr.trim().isEmpty()) {
                resp.setStatus(400);
                out.print("{\"error\":\"Thiếu productId hoặc quantity!\"}");
                return;
            }
            int customerId = (int) session.getAttribute("userId");
            int productId = Integer.parseInt(productIdStr.trim());
            int quantity = Integer.parseInt(quantityStr.trim());
            String variantIdStr = req.getParameter("variantId");
            System.out.println("variantId=" + variantIdStr);
            Integer variantId = null;
            if (variantIdStr != null && !variantIdStr.trim().isEmpty()) {
                try {
                    variantId = Integer.parseInt(variantIdStr.trim());
                } catch (NumberFormatException e) {
                    variantId = null;
                }
            }
            try (Connection conn = Connect.kn()) {
                ShoppingCartDao dao = new ShoppingCartDao(conn);
                dao.addOrUpdateCartItem(customerId, productId, variantId, quantity);
                out.print("{\"success\":true}");
            }
        } catch (Exception ex) {
            resp.setStatus(500);
            String msg = ex.getMessage() != null ? ex.getMessage().replace("\"", "'") : "Unknown error";
            resp.getWriter().print("{\"error\":\"" + msg + "\"}");
        }
    }

    @Override
    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Xóa sản phẩm khỏi giỏ hàng
        resp.setContentType("application/json;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        try {
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute("userEmail") == null || session.getAttribute("userId") == null) {
                resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                out.print("{\"error\":\"Chưa đăng nhập\"}");
                return;
            }
            int customerId = (int) session.getAttribute("userId");
            int productId = Integer.parseInt(req.getParameter("productId"));
            String variantIdStr = req.getParameter("variantId");
            System.out.println("productId=" + productId);
            System.out.println("variantId=" + variantIdStr);
            Integer variantId = null;
            if (variantIdStr != null && !variantIdStr.trim().isEmpty()) {
                try {
                    variantId = Integer.parseInt(variantIdStr.trim());
                } catch (NumberFormatException e) {
                    variantId = null;
                }
            }
            try (Connection conn = Connect.kn()) {
                ShoppingCartDao dao = new ShoppingCartDao(conn);
                dao.removeCartItem(customerId, productId, variantId);
                out.print("{\"success\":true}");
            }
        } catch (Exception ex) {
            resp.setStatus(500);
            String msg = ex.getMessage() != null ? ex.getMessage().replace("\"", "'") : "Unknown error";
            resp.getWriter().print("{\"error\":\"" + msg + "\"}");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Lấy toàn bộ giỏ hàng của user
        resp.setContentType("application/json;charset=UTF-8");
        try (PrintWriter out = resp.getWriter()) {
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute("userEmail") == null) {
                resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                out.print("{\"error\":\"Chưa đăng nhập\"}");
                return;
            }
            int customerId = getCustomerIdBySession(session);
            try (Connection conn = Connect.kn()) {
                ShoppingCartDao dao = new ShoppingCartDao(conn);
                List<Map<String, Object>> cart = dao.getCartByCustomerId(customerId);
                out.print(listToJson(cart));
            }
        } catch (Exception ex) {
            resp.setStatus(500);
            resp.getWriter().print("{\"error\":\"" + ex.getMessage() + "\"}");
        }
    }

    private int getCustomerIdBySession(HttpSession session) {
        // TODO: Lấy customer_id từ session hoặc ánh xạ userEmail sang customer_id
        // Ở đây giả sử user_id = customer_id
        return (int) session.getAttribute("userId");
    }

    private String listToJson(List<Map<String, Object>> list) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < list.size(); i++) {
            Map<String, Object> row = list.get(i);
            sb.append("{");
            int j = 0;
            for (Map.Entry<String, Object> entry : row.entrySet()) {
                sb.append("\"").append(entry.getKey()).append("\":");
                if (entry.getValue() instanceof Number) {
                    sb.append(entry.getValue());
                } else {
                    sb.append('"').append(entry.getValue()).append('"');
                }
                if (++j < row.size()) sb.append(",");
            }
            sb.append("}");
            if (i < list.size() - 1) sb.append(",");
        }
        sb.append("]");
        return sb.toString();
    }
} 