package Controller;

import DAO.ProductDao;
import Model.Product;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ViewInventoryServlet", urlPatterns = {"/viewinventory"})
public class ViewInventoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            ProductDao dao = new ProductDao();
            List<Product> inventory = dao.getAllProducts();
            request.setAttribute("inventory", inventory);
            request.getRequestDispatcher("viewinventory.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
} 
 
 
 
 
 
 