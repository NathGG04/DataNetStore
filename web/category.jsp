<%-- 
    Document   : home
    Created on : Oct 28, 2025, 1:41:45 PM
    Author     : nathv
--%>

<%@page import="DAO.ProductImageDao"%>
<%@page import="DAO.ProductDao"%>
<%@page import="java.util.List"%>
<%@page import="Model.ProductImage"%>
<%@page import="Model.Product"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String cat = request.getParameter("cat");
    String search = request.getParameter("search");
    List<Product> productList = null;

    try {
        ProductDao dao = new ProductDao();

        if (search != null && !search.trim().isEmpty()) {
            // 🔍 Nếu người dùng nhập từ khóa thì tìm kiếm theo tên sản phẩm
            productList = dao.searchProductsByName(search.trim());
        } else if (cat == null || cat.equals("all") || cat.isEmpty()) {
            // Nếu không có tìm kiếm và danh mục là "tất cả" → lấy toàn bộ
            productList = dao.getAllProducts();
        } else {
            // (Tạm thời) nếu có cat cụ thể mà bạn chưa có hàm lọc theo danh mục
            productList = dao.getAllProducts();
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    ProductImageDao imgDao = null;
    try {
        imgDao = new DAO.ProductImageDao();
    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>DataNet Store</title>
        <link href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css" rel="stylesheet">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <%@ include file="header.jsp" %>
        <main class="main-content">
            <div class="search-box">
                        <form action="category.jsp" method="get">
                            <input type="text" name="search" placeholder="Tìm kiếm sản phẩm..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : ""%>">
                            <button type="submit"><i class="ri-search-line"></i> Tìm</button>
                        </form>
                    </div>
            <div class="content-flex">
                <div class="left-col">
                    <div class="category-explorer">
                        <div class="category-header" style="font-size: 15px;  width: 100%;background-color:#000000 ; color: #fff;"><i class="ri-menu-line menu-btn" id="menuBtn"></i> DANH MỤC SẢN PHẨM</div>
                        <div class="category-list">              
                            <span onclick="#">Thiết Bị Lưu Trữ</span>
                            <span onclick="#">Thiết Bị Mạng</span>  
                        </div>
                    </div>       
                </div>
                <div class="right-col">
                    <% if (productList != null) {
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
                    <div class="cartegory-right-content-item">
                        <a href="products.jsp?id=<%=p.getProductId()%>">
                            <% if (img != null && img.getImageUrl() != null && !img.getImageUrl().isEmpty()) {%>
                            <img src="<%= img.getImageUrl()%>" alt="" onerror="this.onerror=null;this.src='image/no-image.png';">
                            <% } else { %>
                            <img src="image/no-image.png" alt="">
                            <% }%>
                            <h1><%=p.getProductName()%></h1>
                        </a>    

                        <p><%= new java.text.DecimalFormat("#,###").format(p.getPrice())%> đ</p>

                    </div>
                    <%  }
                    } else { %>
                    <p>Không có sản phẩm nào!</p>
                    <% }%>
                </div>
            </div>

        </main>
        <%@ include file="footer.jsp" %>
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const items = document.querySelectorAll('.category-item.has-children');
                items.forEach(function (item) {
                    item.addEventListener('click', function () {
                        item.classList.toggle('active');
                    });
                });
            });
        </script>
    </body>
</html>

