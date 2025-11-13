package controller;

import DAO.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;
import Model.User;

@WebServlet("/forgotpassword")
public class ForgotPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            
            UserDAO userDAO = new UserDAO();
            User user = userDAO.getUserByEmailAndPhone(email, phone);
            
            if (user != null) {
                // Hiển thị thông báo chứa mật khẩu
                request.setAttribute("message", "Mật khẩu của bạn là: <b style='color:red'>" + user.getPassword() + "</b>");
            } else {
                request.setAttribute("message", "Email hoặc số điện thoại không đúng!");
            }
            request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
        } catch (Exception ex) {
            Logger.getLogger(ForgotPasswordServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
}