package DAO;

import Controller.Connect;
import Model.Product;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import Model.ProductImage;

public class ProductDao {

    private Connection conn;

    public ProductDao() throws Exception {
        conn = Connect.kn();
        if (conn == null) {
            throw new SQLException("Không thể kết nối tới cơ sở dữ liệu. Hãy kiểm tra lại kết nối!");
        }
    }

    public List<Integer> getAvailableBrandIdsByCategoryId(int categoryId) throws SQLException {
        List<Integer> brandIds = new ArrayList<>();
        String sql = "SELECT DISTINCT brand_id FROM products WHERE category_id = ?";
        try (Connection con = Controller.Connect.kn(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, categoryId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    brandIds.add(rs.getInt("brand_id"));
                }
            }

        }
        return brandIds;
    }

    public List<Product> getProductsFiltered(int categoryId, List<Integer> brandIds, Double minPrice, Double maxPrice) throws SQLException {
        List<Product> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM products WHERE category_id = ?");

        boolean hasBrandFilter = brandIds != null && !brandIds.isEmpty();
        boolean hasMinPrice = minPrice != null && !minPrice.isNaN() && minPrice >= 0;
        boolean hasMaxPrice = maxPrice != null && !maxPrice.isNaN() && maxPrice >= 0;
        if (hasBrandFilter) {
            sql.append(" AND brand_id IN (");
            for (int i = 0; i < brandIds.size(); i++) {
                sql.append("?");
                if (i < brandIds.size() - 1) {
                    sql.append(",");
                }
            }
            sql.append(")");
        }
        if (hasMinPrice && hasMaxPrice) {
            sql.append(" AND price BETWEEN ? AND ?");
        } else if (hasMinPrice) {
            sql.append(" AND price >= ?");
        } else if (hasMaxPrice) {
            sql.append(" AND price <= ?");

            try (Connection con = Controller.Connect.kn(); PreparedStatement ps = con.prepareStatement(sql.toString())) {

                int index = 1;
                ps.setInt(index++, categoryId);

                if (hasBrandFilter) {
                    for (int brandId : brandIds) {
                        ps.setInt(index++, brandId);
                    }
                }

                if (hasMinPrice && hasMaxPrice) {
                    ps.setBigDecimal(index++, java.math.BigDecimal.valueOf(minPrice));
                    ps.setBigDecimal(index++, java.math.BigDecimal.valueOf(maxPrice));
                } else if (hasMinPrice) {
                    ps.setBigDecimal(index++, java.math.BigDecimal.valueOf(minPrice));
                } else if (hasMaxPrice) {
                    ps.setBigDecimal(index++, java.math.BigDecimal.valueOf(maxPrice));
                }

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Product p = new Product();
                        p.setProductId(rs.getInt("product_id"));
                        p.setProductName(rs.getString("product_name"));
                        p.setDescription(rs.getString("description"));
                        p.setPrice(rs.getBigDecimal("price"));
                        p.setDiscountPrice(rs.getBigDecimal("discount_price"));
                        p.setStockQuantity(rs.getInt("stock_quantity"));
                        p.setSku(rs.getString("sku"));
                        p.setIngredients(rs.getString("ingredients"));
                        p.setCategoryId(rs.getInt("category_id"));
                        p.setBrandId(rs.getInt("brand_id"));
                        p.setStatus(rs.getString("status"));
                        p.setRatingAverage(rs.getFloat("rating_average"));
                        p.setReviewCount(rs.getInt("review_count"));
                        p.setCreatedAt(rs.getTimestamp("created_at"));
                        p.setUpdatedAt(rs.getTimestamp("updated_at"));
                        list.add(p);
                    }
                }
            }
        } return list;
    }
        // Thêm sản phẩm mới
      public void addProduct(Product product) throws SQLException {
        String sql = "INSERT INTO products (product_name, description, price, discount_price, stock_quantity, sku, ingredients, category_id, brand_id, status, rating_average, review_count, created_at, updated_at) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, product.getProductName());
            ps.setString(2, product.getDescription());
            ps.setBigDecimal(3, product.getPrice());
            ps.setBigDecimal(4, product.getDiscountPrice());
            ps.setInt(5, product.getStockQuantity());
            ps.setString(6, product.getSku());
            ps.setString(7, product.getIngredients());
            ps.setInt(8, product.getCategoryId());
            ps.setInt(9, product.getBrandId());
            ps.setString(10, product.getStatus());
            ps.setFloat(11, product.getRatingAverage());
            ps.setInt(12, product.getReviewCount());
            ps.setTimestamp(13, product.getCreatedAt());
            ps.setTimestamp(14, product.getUpdatedAt());
            ps.executeUpdate();
        }
      }


    // Thêm sản phẩm mới và trả về product_id vừa tạo
    public int addProductReturnId(Product product) throws SQLException {
        String sql = "INSERT INTO products (product_name, description, price, discount_price, stock_quantity, sku, ingredients, category_id, brand_id, status, rating_average, review_count, created_at, updated_at) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, product.getProductName());
            ps.setString(2, product.getDescription());
            ps.setBigDecimal(3, product.getPrice());
            ps.setBigDecimal(4, product.getDiscountPrice());
            ps.setInt(5, product.getStockQuantity());
            ps.setString(6, product.getSku());
            ps.setString(7, product.getIngredients());
            ps.setInt(8, product.getCategoryId());
            ps.setInt(9, product.getBrandId());
            ps.setString(10, product.getStatus());
            ps.setFloat(11, product.getRatingAverage());
            ps.setInt(12, product.getReviewCount());
            ps.setTimestamp(13, product.getCreatedAt());
            ps.setTimestamp(14, product.getUpdatedAt());
            int affectedRows = ps.executeUpdate();
            if (affectedRows == 0) {
                throw new SQLException("Creating product failed, no rows affected.");
            }
            try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1);
                } else {
                    throw new SQLException("Creating product failed, no ID obtained.");
                }
            }
        }
    }

    // Cập nhật sản phẩm (update toàn bộ các trường)
    public void updateProduct(Product product) throws SQLException {
        String sql = "UPDATE products SET product_name = ?, description = ?, price = ?, discount_price = ?, stock_quantity = ?, sku = ?, ingredients = ?, category_id = ?, brand_id = ?, status = ?, rating_average = ?, review_count = ?, updated_at = ? "
                + "WHERE product_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, product.getProductName());
            ps.setString(2, product.getDescription());
            ps.setBigDecimal(3, product.getPrice());
            ps.setBigDecimal(4, product.getDiscountPrice());
            ps.setInt(5, product.getStockQuantity());
            ps.setString(6, product.getSku());
            ps.setString(7, product.getIngredients());
            ps.setInt(8, product.getCategoryId());
            ps.setInt(9, product.getBrandId());
            ps.setString(10, product.getStatus());
            ps.setFloat(11, product.getRatingAverage());
            ps.setInt(12, product.getReviewCount());
            ps.setTimestamp(13, product.getUpdatedAt());
            ps.setInt(14, product.getProductId());
            ps.executeUpdate();
        }
    }

    // Xóa sản phẩm
    public void deleteProduct(int productId) throws SQLException {
        // Xóa ảnh liên quan trước
        String sqlImg = "DELETE FROM product_images WHERE product_id = ?";
        try (PreparedStatement psImg = conn.prepareStatement(sqlImg)) {
            psImg.setInt(1, productId);
            psImg.executeUpdate();
        }
        // Sau đó xóa sản phẩm
        String sql = "DELETE FROM products WHERE product_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, productId);
            ps.executeUpdate();
        }
    }

    // Lấy tất cả sản phẩm
    public List<Product> getAllProducts() throws SQLException {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products";
        try (PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Product p = new Product();
                p.setProductId(rs.getInt("product_id"));
                p.setProductName(rs.getString("product_name"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getBigDecimal("price"));
                p.setDiscountPrice(rs.getBigDecimal("discount_price"));
                p.setStockQuantity(rs.getInt("stock_quantity"));
                p.setSku(rs.getString("sku"));
                p.setIngredients(rs.getString("ingredients"));
                p.setCategoryId(rs.getInt("category_id"));
                p.setBrandId(rs.getInt("brand_id"));
                p.setStatus(rs.getString("status"));
                p.setRatingAverage(rs.getFloat("rating_average"));
                p.setReviewCount(rs.getInt("review_count"));
                p.setCreatedAt(rs.getTimestamp("created_at"));
                p.setUpdatedAt(rs.getTimestamp("updated_at"));
                // Lấy ảnh chính từ bảng product_images
                String imgSql = "SELECT image_url FROM product_images WHERE product_id = ? AND is_primary = 1 LIMIT 1";
                try (PreparedStatement imgPs = conn.prepareStatement(imgSql)) {
                    imgPs.setInt(1, p.getProductId());
                    try (ResultSet imgRs = imgPs.executeQuery()) {
                        if (imgRs.next()) {
                            p.setImageUrl(imgRs.getString("image_url"));
                        }
                    }
                }
                list.add(p);
            }
        }
        return list;
    }

    // Lấy sản phẩm theo ID
    public Product getProductById(int id) throws SQLException {
        String sql = "SELECT * FROM products WHERE product_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Product p = new Product();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setDescription(rs.getString("description"));
                    p.setPrice(rs.getBigDecimal("price"));
                    p.setDiscountPrice(rs.getBigDecimal("discount_price"));
                    p.setStockQuantity(rs.getInt("stock_quantity"));
                    p.setSku(rs.getString("sku"));
                    p.setIngredients(rs.getString("ingredients"));
                    p.setCategoryId(rs.getInt("category_id"));
                    p.setBrandId(rs.getInt("brand_id"));
                    p.setStatus(rs.getString("status"));
                    p.setRatingAverage(rs.getFloat("rating_average"));
                    p.setReviewCount(rs.getInt("review_count"));
                    p.setCreatedAt(rs.getTimestamp("created_at"));
                    p.setUpdatedAt(rs.getTimestamp("updated_at"));
                    // Lấy ảnh chính từ bảng product_images
                    String imgSql = "SELECT image_url FROM product_images WHERE product_id = ? AND is_primary = 1 LIMIT 1";
                    try (PreparedStatement imgPs = conn.prepareStatement(imgSql)) {
                        imgPs.setInt(1, p.getProductId());
                        try (ResultSet imgRs = imgPs.executeQuery()) {
                            if (imgRs.next()) {
                                p.setImageUrl(imgRs.getString("image_url"));
                            }
                        }
                    }
                    return p;
                }
            }
        }
        return null;
    }

    // Lấy sản phẩm theo categoryId
    public List<Product> getProductsByCategory(int categoryId) throws SQLException {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE category_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setDescription(rs.getString("description"));
                    p.setPrice(rs.getBigDecimal("price"));
                    p.setDiscountPrice(rs.getBigDecimal("discount_price"));
                    p.setStockQuantity(rs.getInt("stock_quantity"));
                    p.setSku(rs.getString("sku"));
                    p.setIngredients(rs.getString("ingredients"));
                    p.setCategoryId(rs.getInt("category_id"));
                    p.setBrandId(rs.getInt("brand_id"));
                    p.setStatus(rs.getString("status"));
                    p.setRatingAverage(rs.getFloat("rating_average"));
                    p.setReviewCount(rs.getInt("review_count"));
                    p.setCreatedAt(rs.getTimestamp("created_at"));
                    p.setUpdatedAt(rs.getTimestamp("updated_at"));
                    // Nếu có các trường ảnh, bổ sung ở đây
                    list.add(p);
                }
            }
        }
        return list;
    }
// 🔍 Thêm mới — tìm kiếm sản phẩm theo tên

    public List<Product> searchProductsByName(String keyword) throws SQLException {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE product_name LIKE ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setPrice(rs.getBigDecimal("price"));
                    p.setDiscountPrice(rs.getBigDecimal("discount_price"));
                    p.setDescription(rs.getString("description"));
                    p.setCategoryId(rs.getInt("category_id"));
                    list.add(p);
                }
            }
        }
        return list;
    }

    // Lấy sản phẩm theo từ khóa trong tên
    public List<Product> getProductsByKeyword(String keyword) throws SQLException {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE product_name LIKE ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setDescription(rs.getString("description"));
                    p.setPrice(rs.getBigDecimal("price"));
                    p.setDiscountPrice(rs.getBigDecimal("discount_price"));
                    p.setStockQuantity(rs.getInt("stock_quantity"));
                    p.setSku(rs.getString("sku"));
                    p.setIngredients(rs.getString("ingredients"));
                    p.setCategoryId(rs.getInt("category_id"));
                    p.setBrandId(rs.getInt("brand_id"));
                    p.setStatus(rs.getString("status"));
                    p.setRatingAverage(rs.getFloat("rating_average"));
                    p.setReviewCount(rs.getInt("review_count"));
                    p.setCreatedAt(rs.getTimestamp("created_at"));
                    p.setUpdatedAt(rs.getTimestamp("updated_at"));
                    list.add(p);
                }
            }
        }
        return list;
    }

    // (tuỳ chọn) đóng kết nối
    public void close() throws SQLException {
        if (conn != null && !conn.isClosed()) {
            conn.close();
        }
    }
}