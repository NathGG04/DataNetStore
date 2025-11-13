package Controller;

import DAO.SupplierDao;
import Model.Supplier;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet(name = "AddSupplierServlet", urlPatterns = {"/addsupplier"})
public class AddSupplierServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            String supplierName = request.getParameter("supplier_name");
            String contactPerson = request.getParameter("contact_person");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String notes = request.getParameter("notes");
            int isActive = 1;
            if (request.getParameter("is_active") != null) {
                isActive = Integer.parseInt(request.getParameter("is_active"));
            }
            Supplier supplier = new Supplier();
            supplier.setSupplierName(supplierName);
            supplier.setContactPerson(contactPerson);
            supplier.setEmail(email);
            supplier.setPhone(phone);
            supplier.setAddress(address);
            supplier.setNotes(notes);
            supplier.setIsActive(isActive);
            SupplierDao dao = new SupplierDao();
            dao.insertSupplier(supplier);
            response.sendRedirect("viewsupplier");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
} 