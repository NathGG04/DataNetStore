/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import DAO.ProductDao;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.math.BigDecimal;
import java.util.List;
import Model.Product;
import java.sql.Timestamp;
import java.time.Instant;

/**
 *
 * @author nathv
 */
@WebServlet(name = "EditProductDao", urlPatterns = {"/editproduct"})
public class EditProductDao extends HttpServlet {
    private ProductDao productDao;


 @Override
    public void init() throws ServletException {
        try {
            productDao = new ProductDao();
        } catch (Exception e) {
            throw new ServletException("Không thể khởi tạo ProductDao", e);
        }
    }


    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet EditProductDao</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet EditProductDao at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
      String action = request.getParameter("action");
        try {
            if ("view".equals(action)) {
                List<Product> productList = productDao.getAllProducts();
                request.setAttribute("products", productList);
                RequestDispatcher rd = request.getRequestDispatcher("viewproduct.jsp");
                rd.forward(request, response);

            } else if ("edit".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Product product = productDao.getProductById(id);
                request.setAttribute("product", product);
                RequestDispatcher rd = request.getRequestDispatcher("editproduct.jsp");
                rd.forward(request, response);

            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                productDao.deleteProduct(id);
                response.sendRedirect("product?action=view");

            } else {
                response.sendRedirect("error.jsp"); // hoặc trang mặc định
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }

    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
       String action = request.getParameter("action");
        try {
            if ("add".equals(action)) {
                Product p = buildProductFromRequest(request);
                productDao.addProduct(p);
                response.sendRedirect("product?action=view");

            } else if ("update".equals(action)) {
                Product p = buildProductFromRequest(request);
                productDao.updateProduct(p);
                response.sendRedirect("product?action=view");

            } else {
                response.sendRedirect("error.jsp");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Lỗi khi xử lý dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    private Product buildProductFromRequest(HttpServletRequest request) {
        Product p = new Product();
        p.setProductId(Integer.parseInt(request.getParameter("productId")));
        p.setProductName(request.getParameter("productName"));
        p.setDescription(request.getParameter("description"));
        p.setPrice(new BigDecimal(request.getParameter("price")));
        p.setDiscountPrice(new BigDecimal(request.getParameter("discountPrice")));
        p.setStockQuantity(Integer.parseInt(request.getParameter("stockQuantity")));
        p.setSku(request.getParameter("sku"));
        p.setIngredients(request.getParameter("ingredients"));
        p.setImageUrl(request.getParameter("imageUrl"));
        p.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
        p.setBrandId(Integer.parseInt(request.getParameter("brandId")));
        p.setStatus(request.getParameter("status"));
        p.setRatingAverage(Float.parseFloat(request.getParameter("ratingAverage")));
        p.setReviewCount(Integer.parseInt(request.getParameter("reviewCount")));
        p.setCreatedAt(Timestamp.valueOf(request.getParameter("createdAt")));
        p.setUpdatedAt(Timestamp.from(Instant.now())); // cập nhật hiện tại
        return p;
    }

    

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
