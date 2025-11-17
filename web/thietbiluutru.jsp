<%-- 
    Document   : thietbiluutru
    Created on : Nov 13, 2025, 5:19:24 AM
    Author     : nathv
--%>

<%@page import="DAO.ProductImageDao"%>
<%@page import="DAO.ProductDao"%>
<%@page import="java.util.List"%>
<%@page import="Model.ProductImage"%>
<%@page import="Model.Product"%>
<%@page import="DAO.BrandDao"%>
<%@page import="Model.Brands"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Định dạng giá
    java.text.DecimalFormat priceFormat = new java.text.DecimalFormat("#,###");

    // === LẤY THAM SỐ LỌC TỪ REQUEST ===

    // 1. Lọc theo Thương hiệu (Brand)
    String[] brandParams = request.getParameterValues("brand");
    List<Integer> selectedBrandIds = new ArrayList<>();
    if (brandParams != null) {
        for (String brandParam : brandParams) {
            if (brandParam != null && !brandParam.trim().isEmpty()) {
                try {
                    int id = Integer.parseInt(brandParam.trim());
                    if (id > 0) {
                        selectedBrandIds.add(id);
                    }
                } catch (NumberFormatException ex) {
                    ex.printStackTrace();
                }
            }
        }
    }

    // 2. Lọc theo Giá (Price)
    Double minPrice = null;
    Double maxPrice = null;
    String minPriceParam = request.getParameter("minPrice");
    String maxPriceParam = request.getParameter("maxPrice");

    if (minPriceParam != null && !minPriceParam.trim().isEmpty()) {
        try {
            double parsed = Double.parseDouble(minPriceParam.trim());
            if (parsed >= 0) {
                minPrice = parsed;
            }
        } catch (NumberFormatException ex) {
            ex.printStackTrace();
        }
    }
    if (maxPriceParam != null && !maxPriceParam.trim().isEmpty()) {
        try {
            double parsed = Double.parseDouble(maxPriceParam.trim());
            if (parsed >= 0) {
                maxPrice = parsed;
            }
        } catch (NumberFormatException ex) {
            ex.printStackTrace();
        }
    }

    // Đảo ngược nếu min > max
    if (minPrice != null && maxPrice != null && minPrice > maxPrice) {
        double temp = minPrice;
        minPrice = maxPrice;
        maxPrice = temp;
    }

    // === TRUY VẤN DATABASE DỰA TRÊN BỘ LỌC ===

    // Giả định ID danh mục cho "Thiết bị lưu trữ" là 1
    final int CATEGORY_ID_LUUTRU = 1;

    List<Product> productList = new ArrayList<>();
    List<Brands> brandOptions = new ArrayList<>(); // Danh sách brand cho bộ lọc

    try {
        ProductDao dao = new ProductDao();
        // Lấy sản phẩm ĐÃ ĐƯỢC LỌC từ DAO
        productList = dao.getProductsFiltered(CATEGORY_ID_LUUTRU, selectedBrandIds, minPrice, maxPrice);

        // Lấy các brand có sẵn cho danh mục này để hiển thị trong bộ lọc
        List<Integer> availableBrandIds = dao.getAvailableBrandIdsByCategoryId(CATEGORY_ID_LUUTRU);
        
        if (availableBrandIds != null && !availableBrandIds.isEmpty()) {
            try {
                BrandDao brandDao = new BrandDao();
                brandOptions = brandDao.getBrandsByIds(availableBrandIds);
                // Sắp xếp tên brand theo A-Z
                if (brandOptions != null && !brandOptions.isEmpty()) {
                    java.util.Collections.sort(brandOptions, new java.util.Comparator<Brands>() {
                        @Override
                        public int compare(Brands o1, Brands o2) {
                            if (o1 == null || o1.getBrandName() == null) return -1;
                            if (o2 == null || o2.getBrandName() == null) return 1;
                            return o1.getBrandName().compareToIgnoreCase(o2.getBrandName());
                        }
                    });
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    // Chuẩn bị DAO hình ảnh
    ProductImageDao imgDao = null;
    try {
        imgDao = new DAO.ProductImageDao();
    } catch (Exception ex) {
        ex.printStackTrace();
    }

    // Kiểm tra xem có bộ lọc nào đang được áp dụng không (để hiển thị nút "Xóa lọc")
    boolean hasActiveFilters = !selectedBrandIds.isEmpty() || minPrice != null || maxPrice != null;
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>DataNet Store</title>
        <link href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css" rel="stylesheet">
        <link rel="stylesheet" href="style.css">
        <%-- Không cần style cho bộ lọc cũ nữa --%>
    </head>
    <body>
        <%@ include file="header.jsp" %>
        <main class="main-content">
            <div class="content-flex">
                
                <%-- === PHẦN LEFT-COL ĐÃ SỬA === --%>
                <div class="left-col">
                    <form class="category-explorer" style="border-color:#000; width: 100%; margin-bottom: 24px;"
                          method="get" action="thietbiluutru.jsp">
                        
                        <div class="category-header" style="font-size: 18px; width: 100%; background-color:#000000; color: #fff;">BỘ LỌC SẢN PHẨM</div>
                        
                        <%-- Phần lọc Thương hiệu --%>
                        <div class="filter-section" style="padding: 16px 12px;">
                            <h3 style="font-size: 16px; margin-bottom: 12px;">Thương hiệu</h3>
                            <% if (!brandOptions.isEmpty()) {
                                   for (Brands brand : brandOptions) {
                                       // Kiểm tra xem brand này có đang được chọn không
                                       boolean checked = selectedBrandIds.contains(brand.getBrandId());
                            %>
                            <div style="margin-bottom: 8px; display: flex; align-items: center; gap: 6px;">
                                <input type="checkbox" name="brand" value="<%= brand.getBrandId()%>" id="brand-<%= brand.getBrandId()%>" <%= checked ? "checked" : ""%>>
                                <label for="brand-<%= brand.getBrandId()%>" style="cursor: pointer;"><%= brand.getBrandName()%></label>
                            </div>
                            <%     
                                   }
                               } else { %>
                            <p style="font-size: 14px; color: #666;">Chưa có thương hiệu nào.</p>
                            <% } %>
                        </div>
                        
                        <%-- Phần lọc Giá --%>
                        <div class="filter-section" style="padding: 0 12px 16px;">
                            <h3 style="font-size: 16px; margin-bottom: 12px;">Khoảng giá (₫)</h3>
                            <div style="display: flex; flex-direction: column; gap: 8px;">
                                <input type="number" name="minPrice" placeholder="Từ" value="<%= minPriceParam != null ? minPriceParam : ""%>" min="0" style="padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
                                <input type="number" name="maxPrice" placeholder="Đến" value="<%= maxPriceParam != null ? maxPriceParam : ""%>" min="0" style="padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
                            </div>
                        </div>
                        
                        <%-- Nút Áp dụng và Xóa lọc --%>
                        <div style="display: flex; gap: 8px; padding: 0 12px 16px;">
                            <button type="submit" style="flex: 1; padding: 10px; background-color: #000; color: #fff; border: none; border-radius: 4px; cursor: pointer;">Áp dụng</button>
                            <% if (hasActiveFilters) { %>
                            <a href="thietbiluutru.jsp" style="flex: 1; text-align: center; padding: 10px; border: 1px solid #ccc; border-radius: 4px; text-decoration: none; color: #000;">Xóa lọc</a>
                            <% } %>
                        </div>
                    </form>
                    
                    <%-- Bạn có thể giữ lại quảng cáo tĩnh nếu muốn --%>
                    <div class="category-explorer" style="border-color:#000; width: 100%;">
                         
                    </div>
                </div>
                 
                <%-- === PHẦN RIGHT-COL ĐÃ SỬA === --%>
                <div class="right-col">
                    <div class="category-explorer" style="width: 100%;">
                        <img src="image/banner1.png" 
                             alt="Banner thiết bị lưu trữ QNAP, NAS Synology" 
                             style="width: 49%; height: auto; margin-bottom: 20px;">
                        <img src="image/banner2.png" 
                             alt="Banner thiết bị lưu trữ QNAP, NAS Synology" 
                             style="width: 49%; height: auto; margin-bottom: 20px;">
                    </div>
                    <div class="category-header" style="font-size: 30px" >
                        Thiết bị lưu trữ
                    </div>
                    <div class="content-flex">
                        <%-- 
                           Vòng lặp này giờ chỉ hiển thị các sản phẩm đã được lọc,
                           vì vậy không cần 'if (p.getCategoryId() == 1)' nữa.
                        --%>
                        <% if (productList != null && !productList.isEmpty()) {
                             for (Product p : productList) {
                                ProductImage img = null;
                                if (imgDao != null) {
                                    try {
                                        img = imgDao.getPrimaryImageByProductId(p.getProductId());
                                    } catch (Exception ex) {
                                        ex.printStackTrace();
                                    }
                                }
                        %>
                        <%-- Không cần data-brand-id hay data-brand-key nữa --%>
                        <div class="cartegory-right-content-item"> 
                            <a href="products.jsp?id=<%=p.getProductId()%>">
                                <% if (img != null && img.getImageUrl() != null && !img.getImageUrl().isEmpty()) {%>
                                <img src="<%= img.getImageUrl()%>" alt="" 
                                     onerror="this.onerror=null;this.src='image/no-image.png';">
                                <% } else { %>
                                <img src="image/no-image.png" alt="">
                                <% }%>
                                <h1><%=p.getProductName()%></h1>
                            </a>

                            <%-- Cải thiện logic hiển thị giá (giống thietbimang.jsp) --%>
                            <div class="products-price">
                                <%
                                    java.math.BigDecimal price = p.getPrice();
                                    java.math.BigDecimal discount = p.getDiscountPrice();
                                    if (discount != null
                                            && price != null
                                            && discount.compareTo(java.math.BigDecimal.ZERO) > 0
                                            && discount.compareTo(price) < 0) {
                                %>
                                <span class="sale-price" style="font-size:15px;"><%= priceFormat.format(discount)%>₫</span>
                                <span class="old-price" style="font-size:15px;"><%= priceFormat.format(price)%>₫</span>
                                <% } else if (price != null) { %>
                                <%= priceFormat.format(price)%> đ
                                <% } else { %>
                                Liên hệ
                                <% } %>
                            </div>
                        </div>
                        <%       }
                        } else { %>
                        <p>Không có sản phẩm nào!</p>
                        <% } %>
                    </div>
                </div>
            </div>
        </main>
        <%@ include file="footer.jsp" %>
        
        <%-- === PHẦN SCRIPT ĐÃ SỬA === --%>
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Giữ lại script cho menu (nếu có)
                const items = document.querySelectorAll('.category-item.has-children');
                items.forEach(function (item) {
                    item.addEventListener('click', function () {
                        item.classList.toggle('active');
                    });
                });
                
                // Xóa toàn bộ script lọc client-side (applyBrandFilter,...)
                // vì việc lọc đã được thực hiện ở server.
            });
        </script>
    </body>
</html>