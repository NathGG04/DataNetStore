// EditUserServlet.java
package Controller;

import java.io.IOException;

import Model.User;
import DAO.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet("/editUser")
public class EditUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    public UserDAO userDAO;

    @Override
    public void init() {
        try {
            userDAO = new UserDAO(); // Khởi tạo DAO
        } catch (Exception ex) {
            Logger.getLogger(EditUserServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("userEmail");

        if (email == null) {
            // Chưa đăng nhập, chuyển hướng đến trang login
            response.sendRedirect("login.jsp");
            return;
        }

        // Lấy user theo email đăng nhập
        try {
            User userToEdit = userDAO.getUserByEmail(email);
            if (userToEdit != null) {
                request.setAttribute("userToEdit", userToEdit);
                request.getRequestDispatcher("editUser.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Không tìm thấy thông tin người dùng");
                request.getRequestDispatcher("profile.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("profile.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set encoding để xử lý tiếng Việt
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("userEmail");

        if (email == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Lấy user hiện tại từ DB để lấy email
        User originalUser = null;
        try {
            originalUser = userDAO.getUserByEmail(email);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("editUser.jsp").forward(request, response);
            return;
        }
        if (originalUser == null) {
            request.setAttribute("error", "Không tìm thấy người dùng");
            request.getRequestDispatcher("editUser.jsp").forward(request, response);
            return;
        }

        // Lấy dữ liệu từ form, KHÔNG lấy email
        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String password = request.getParameter("password");

        try {
            // Tạo object User với thông tin mới
            User updatedUser = new User();
            updatedUser.setUser_id(originalUser.getUser_id());
            updatedUser.setFull_name(fullName);
            updatedUser.setUsername(username);
            updatedUser.setEmail(originalUser.getEmail()); // KHÔNG lấy email từ form
            updatedUser.setPhone(phone);
            updatedUser.setAddress(address);

            // Chỉ cập nhật password nếu user nhập mới
            if (password != null && !password.trim().isEmpty()) {
                updatedUser.setPassword(password);
            }

            // Validate dữ liệu (KHÔNG validate email)
            String validationError = validateUserInput(updatedUser);
            if (validationError != null) {
                request.setAttribute("error", validationError);
                request.setAttribute("userToEdit", updatedUser);
                request.getRequestDispatcher("editUser.jsp").forward(request, response);
                return;
            }

            // Cập nhật trong database
            boolean isUpdated = userDAO.updateUser(updatedUser);

            if (isUpdated) {
                request.setAttribute("success", "Cập nhật thành công");
            } else {
                request.setAttribute("error", "Cập nhật thất bại");
            }
            // Hiển thị lại thông tin đã cập nhật
            request.setAttribute("userToEdit", updatedUser);
            request.getRequestDispatcher("editUser.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("editUser.jsp").forward(request, response);
        }
    }

    private String validateUserInput(User user) {
        if (user.getFull_name() == null || user.getFull_name().trim().isEmpty()) {
            return "Họ tên không được để trống";
        }

        if (user.getUsername() == null || user.getUsername().trim().isEmpty()) {
            return "Tên đăng nhập không được để trống";
        }

        if (user.getPhone() == null || user.getPhone().trim().isEmpty()) {
            return "Số điện thoại không được để trống";
        }

        // Validate phone format (số Việt Nam)
        if (!user.getPhone().matches("^(\\+84|0)[3-9]\\d{8}$")) {
            return "Số điện thoại không hợp lệ";
        }

        return null; // Không có lỗi
    }
}