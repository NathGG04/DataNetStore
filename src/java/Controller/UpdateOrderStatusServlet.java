package Controller;

import DAO.OrderDao;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException; // Cần thiết cho @WebServlet
import java.io.IOException;
import org.json.JSONObject;

@WebServlet("/UpdateOrderStatusServlet")
public class UpdateOrderStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        JSONObject json = new JSONObject();

        try {
            // Kiểm tra NumberFormatException
            String orderIdStr = request.getParameter("orderId");
            if (orderIdStr == null || orderIdStr.isEmpty()) {
                throw new IllegalArgumentException("Mã đơn hàng không được để trống.");
            }
            int orderId = Integer.parseInt(orderIdStr);
            String status = request.getParameter("status");
            
            if (status == null || status.isEmpty()) {
                throw new IllegalArgumentException("Trạng thái không được để trống.");
            }

            OrderDao dao = new OrderDao();
            boolean success = dao.updateOrderStatus(orderId, status);

            if (success) {
                json.put("success", true);
                json.put("message", "Cập nhật trạng thái đơn hàng #" + orderId + " thành công.");
                json.put("status", status);
            } else {
                // Xử lý khi OrderId không tồn tại trong DB (result = 0)
                json.put("success", false);
                json.put("error", "Không tìm thấy đơn hàng ID #" + orderId + " hoặc không có thay đổi.");
            }

        } catch (NumberFormatException e) {
            json.put("success", false);
            json.put("error", "Mã đơn hàng không hợp lệ: " + e.getMessage());
            e.printStackTrace();
        } catch (IllegalArgumentException e) {
            json.put("success", false);
            json.put("error", e.getMessage());
            e.printStackTrace();
        } catch (Exception e) {
            // Xử lý lỗi Database hoặc các Exception khác
            json.put("success", false);
            json.put("error", "Lỗi server trong quá trình cập nhật, vui lòng kiểm tra kết nối DB: " + e.getMessage());
            e.printStackTrace();
        }

        response.getWriter().write(json.toString());
    }
}