package Controller;

import DAO.SupplierDao;
import Model.Supplier;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ViewSupplierServlet", urlPatterns = {"/viewsupplier"})
public class ViewSupplierServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            SupplierDao dao = new SupplierDao();
            List<Supplier> suppliers = dao.getAllSuppliers();
            request.setAttribute("suppliers", suppliers);
            request.getRequestDispatcher("viewsupplier.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
} 
 
 
 
 
 
 