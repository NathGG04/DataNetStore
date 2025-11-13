package Controller;

import Model.User;
import DAO.CustomerDao;
import Model.Customer;
import DAO.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import static java.lang.System.out;

// Loại bỏ: import static java.lang.System.out;
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String sdt = request.getParameter("sdt");
        String fullname = request.getParameter("username");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String district = request.getParameter("district");
        String ward = request.getParameter("ward");

        User u = new User();
        u.setUsername(username);
        u.setEmail(email);
        u.setPassword(password);
        u.setFull_name(fullname);
        u.setPhone(sdt);
        u.setAddress(address);
        u.setRole("customer");
        u.setActive(true);
        u.setVerified(true);
        u.setBlocked(false);

        try {
            UserDAO dao = new UserDAO();
            boolean isValid = dao.exists(username, email);
            if (!isValid) {
                int userId = dao.addUserAndReturnId(u);
                if (userId > 0) {
                    // Thêm vào bảng customers với customer_id = userId
                    Customer customer = new Customer();
                    customer.setCustomerId(userId);
                    customer.setFullName(fullname);
                    customer.setEmail(email);
                    customer.setPhone(sdt);
                    customer.setAddress(address);
                    customer.setActive(true);
                    customer.setCity(city);
                    customer.setDistrict(district);
                    customer.setWard(ward);
                    CustomerDao customerDao = new CustomerDao();
                    customerDao.addCustomerWithId(customer);
                    out.println("<!DOCTYPE html>");
                    out.println("<html><head><title>Đăng ký</title></head><body>");
                    out.println("<h2>Đăng ký thành công!</h2>");
                    out.println("<a href='login.jsp'>Đăng nhập ngay</a>");
                    out.println("</body></html>");

                    response.sendRedirect("login.jsp");
                } else {
                    out.println("<h3>Đăng ký thất bại!</h3>");
                }
            } else {
                out.println("<h3>Tài khoản hoặc email đã tồn tại!</h3>");
            }

        } catch (Exception e) {
            throw new ServletException("Lỗi khi xử lý đăng ký", e);
        }
    }
}
