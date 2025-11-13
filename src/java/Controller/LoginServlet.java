/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;


import DAO.UserDAO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author nathv
 */
import java.io.IOException;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String email = req.getParameter("email").trim();
        String password = req.getParameter("password").trim();

        try {
            UserDAO dao = new UserDAO();
            boolean isValid = dao.checkLogin(email, password);
            if (isValid) {
                HttpSession session = req.getSession(); // tạo hoặc lấy session hiện tại
                session.setAttribute("userEmail", email);   // lưu email vào session
                // Lấy role từ DB
                Model.User user = dao.getUserByEmail(email);
                if (user != null) {
                    session.setAttribute("userRole", user.getRole()); // Lưu role vào session
                    session.setAttribute("userId", user.getUser_id()); // Lưu userId vào session
                    session.setAttribute("userFullName", user.getFull_name());
                    if ("admin".equals(user.getRole())) {
                        res.sendRedirect("ADMIN.jsp");
                        return;
                    }else {
                        res.sendRedirect("home.jsp");
                        return;
                    }
                }
                res.sendRedirect("home.jsp"); // fallback
            } else {
                res.sendRedirect("login.jsp?error=true");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("login.jsp?error=true");
        }
    }
}