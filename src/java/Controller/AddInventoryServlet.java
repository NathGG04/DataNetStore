package Controller;

import DAO.InventoryDao;
import Model.InventoryItem;
import DAO.ProductDao;
import Model.Product;
import DAO.ProductImageDao;
import Model.ProductImage;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.Date;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.io.InputStream;
import java.io.FileOutputStream;
import java.nio.file.Paths;
import jakarta.servlet.http.Part;
import java.util.Collection;
import jakarta.servlet.annotation.MultipartConfig;

@WebServlet(name = "AddInventoryServlet", urlPatterns = {"/addinventory"})
@MultipartConfig
public class AddInventoryServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            // Lấy dữ liệu từ form
            String productName = request.getParameter("product_name");
            String description = request.getParameter("description");
            String priceStr = request.getParameter("price");
            if (priceStr == null) {
                // Nếu dùng multipart/form-data, lấy qua Part
                for (Part part : request.getParts()) {
                    if ("price".equals(part.getName())) {
                        priceStr = new java.io.BufferedReader(new java.io.InputStreamReader(part.getInputStream()))
                            .lines().collect(java.util.stream.Collectors.joining("\n"));
                        break;
                    }
                }
            }
            System.out.println("DEBUG multipart: Giá trị priceStr nhận được = '" + priceStr + "'");
            if (priceStr == null || priceStr.trim().isEmpty()) {
                throw new Exception("Giá sản phẩm không được để trống! Giá nhận được: '" + priceStr + "'");
            }
            BigDecimal price = new BigDecimal(priceStr);
            // Giá khuyến mãi có thể để trống, nếu trống thì mặc định là 0
            String discountStr = request.getParameter("discount_price");
            BigDecimal discountPrice = (discountStr != null && !discountStr.trim().isEmpty()) ? new BigDecimal(discountStr) : BigDecimal.ZERO;
            int stockQuantity = Integer.parseInt(request.getParameter("stock_quantity"));
            String sku = request.getParameter("sku");
            String ingredients = request.getParameter("ingredients");
            String imageUrl = "";
            Part imagePart = request.getPart("imageUrl");
            String fileName = null;
            if (imagePart != null && imagePart.getSubmittedFileName() != null && !imagePart.getSubmittedFileName().isEmpty()) {
                fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString().replaceAll("[^a-zA-Z0-9._-]", "_");
                // Luôn lưu vào thư mục web/uploaded_images
                String uploadPath = getServletContext().getRealPath("/uploaded_images");
                if (uploadPath == null || uploadPath.isEmpty()) {
                    uploadPath = getServletContext().getResource("/uploaded_images").getPath();
                }
                if (!uploadPath.endsWith(java.io.File.separator)) uploadPath += java.io.File.separator;
                java.io.File uploadDir = new java.io.File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                try (InputStream input = imagePart.getInputStream();
                     FileOutputStream output = new FileOutputStream(uploadPath + fileName)) {
                    byte[] buffer = new byte[1024];
                    int bytesRead;
                    while ((bytesRead = input.read(buffer)) != -1) {
                        output.write(buffer, 0, bytesRead);
                    }
                }
                imageUrl = "uploaded_images/" + fileName;
            }
            String categoryIdStr = request.getParameter("category_id");
            int categoryId = (categoryIdStr != null && !categoryIdStr.isEmpty()) ? Integer.parseInt(categoryIdStr) : 0;
            String brandName = request.getParameter("brand_name");
            int brandId = 0;
            DAO.BrandDao brandDao = new DAO.BrandDao();
            brandId = brandDao.getBrandIdByName(brandName);
            if (brandId == -1) {
                // Thêm mới brand
                Model.Brands newBrand = new Model.Brands();
                newBrand.setBrandName(brandName);
                newBrand.setDescription("");
                newBrand.setLogoUrl("");
                newBrand.setCountryOrigin("");
                newBrand.setActive(true);
                newBrand.setCreatedAt(new java.sql.Timestamp(System.currentTimeMillis()));
                brandId = brandDao.addBrandReturnId(newBrand);
            }
            String status = request.getParameter("status");
            String ratingAvgStr = request.getParameter("rating_average");
            float ratingAverage = (ratingAvgStr != null && !ratingAvgStr.isEmpty()) ? Float.parseFloat(ratingAvgStr) : 0;
            String reviewCountStr = request.getParameter("review_count");
            int reviewCount = (reviewCountStr != null && !reviewCountStr.isEmpty()) ? Integer.parseInt(reviewCountStr) : 0;
            Timestamp now = new Timestamp(System.currentTimeMillis());

            Product product = new Product();
            product.setProductName(productName);
            product.setDescription(description);
            product.setPrice(price);
            product.setDiscountPrice(discountPrice);
            product.setStockQuantity(stockQuantity);
            product.setSku(sku);
            product.setIngredients(ingredients);
            product.setImageUrl(imageUrl);
            product.setCategoryId(categoryId);
            product.setBrandId(brandId);
            product.setStatus(status);
            product.setRatingAverage(ratingAverage);
            product.setReviewCount(reviewCount);
            product.setCreatedAt(now);
            product.setUpdatedAt(now);

            ProductDao dao = new ProductDao();
            int newProductId = dao.addProductReturnId(product);

            // Lưu ảnh đại diện (is_primary=1)
            if (!imageUrl.isEmpty()) {
                ProductImageDao imgDao = new ProductImageDao();
                ProductImage img = new ProductImage();
                img.setProductId(newProductId);
                img.setImageUrl(imageUrl);
                img.setAltText(productName);
                img.setSortOrder(0);
                img.setPrimary(true);
                imgDao.addProductImage(img);
            }
            // Lưu các ảnh phụ (is_primary=0)
            Collection<Part> parts = request.getParts();
            int sortOrder = 1;
            for (Part part : parts) {
                if ("imageUrls".equals(part.getName()) && part.getSize() > 0 && part.getSubmittedFileName() != null && !part.getSubmittedFileName().isEmpty()) {
                    String galleryFileName = Paths.get(part.getSubmittedFileName()).getFileName().toString().replaceAll("[^a-zA-Z0-9._-]", "_");
                    // Luôn lưu vào thư mục web/uploaded_images
                    String uploadPath = getServletContext().getRealPath("/uploaded_images");
                    if (uploadPath == null || uploadPath.isEmpty()) {
                        uploadPath = getServletContext().getResource("/uploaded_images").getPath();
                    }
                    if (!uploadPath.endsWith(java.io.File.separator)) uploadPath += java.io.File.separator;
                    java.io.File uploadDir = new java.io.File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdirs();
                    try (InputStream input = part.getInputStream();
                         FileOutputStream output = new FileOutputStream(uploadPath + galleryFileName)) {
                        byte[] buffer = new byte[1024];
                        int bytesRead;
                        while ((bytesRead = input.read(buffer)) != -1) {
                            output.write(buffer, 0, bytesRead);
                        }
                    }
                    ProductImage img = new ProductImage();
                    img.setProductId(newProductId);
                    img.setImageUrl("uploaded_images/" + galleryFileName);
                    img.setAltText(productName);
                    img.setSortOrder(sortOrder++);
                    img.setPrimary(false);
                    ProductImageDao imgDao = new ProductImageDao();
                    imgDao.addProductImage(img);
                }
            }
            response.sendRedirect("viewinventory");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            DAO.CategoryDao categoryDao = new DAO.CategoryDao();
            java.util.List<Model.Category> categories = categoryDao.getAllCategories();
            DAO.BrandDao brandDao = new DAO.BrandDao();
            java.util.List<Model.Brands> brands = brandDao.getAllBrands();
            DAO.SupplierDao supplierDao = new DAO.SupplierDao();
            java.util.List<Model.Supplier> suppliers = supplierDao.getAllSuppliers();
            request.setAttribute("categories", categories);
            request.setAttribute("brands", brands);
            request.setAttribute("suppliers", suppliers);
            request.getRequestDispatcher("addinventory.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
} 