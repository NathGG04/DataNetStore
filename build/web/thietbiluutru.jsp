<%-- 
    Document   : thietbimang
    Created on : Nov 13, 2025, 5:19:24 AM
    Author     : nathv
--%>

<%@page import="DAO.ProductImageDao"%>
<%@page import="DAO.ProductDao"%>
<%@page import="java.util.List"%>
<%@page import="Model.ProductImage"%>
<%@page import="Model.Product"%>
<%@page import="Model.Product"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String cat = request.getParameter("cat");
    List<Product> productList = null;
    try {
        ProductDao dao = new ProductDao();
        if (cat == null || cat.equals("all") || cat.isEmpty()) {
            productList = dao.getAllProducts();
        } else {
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
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>DataNet Store</title>
        <link href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css" rel="stylesheet">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <%@ include file="header.jsp" %>
        <main class="main-content">
            <div class="content-flex">
                <div class="left-col"> 
                    <div class="category-explorer" style="border-color:#000 ;  width: 100%;">
                <img src="image/synology.png" 
                     alt="Banner thiết bị lưu trữ QNAP, NAS Synology" 
                     style="width: 25%; height: auto; margin-bottom: 20px;">
                <img src="image/wdgreen.png" 
                     alt="Banner thiết bị lưu trữ QNAP, NAS Synology" 
                     style="width: 25%; height: auto; margin-bottom: 20px;">
                <img src="image/kingstone.png" 
                     alt="Banner thiết bị lưu trữ QNAP, NAS Synology" 
                     style="width: 25%; height: auto; margin-bottom: 20px;">
                <img src="image/Toshiba.png" 
                     alt="Banner thiết bị lưu trữ QNAP, NAS Synology" 
                     style="width: 25%; height: auto; margin-bottom: 20px;">
            </div>
                </div>
                <div class="right-col">
                    <div class="category-explorer" style="width: 100%;">
                <img src="image/banner3.png" 
                     alt="Banner thiết bị lưu trữ QNAP, NAS Synology" 
                     style="width: 49%; height: auto; margin-bottom: 20px;">
                <img src="image/banner4.png" 
                     alt="Banner thiết bị lưu trữ QNAP, NAS Synology" 
                     style="width: 49%; height: auto; margin-bottom: 20px;">
            </div>
            <div class="category-header" style="font-size: 30px" >
                Thiết bị lưu trữ
            </div>
            <div class="content-flex">
                <% if (productList != null) {
                        for (Product p : productList) {
                            if (p.getCategoryId() == 1) {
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
                        <img src="<%= img.getImageUrl()%>" alt="" 
                             onerror="this.onerror=null;this.src='image/no-image.png';">
                        <% } else { %>
                        <img src="image/no-image.png" alt="">
                        <% }%>
                        <h1><%=p.getProductName()%></h1>
                    </a>

                    <div class="products-price">
                        <% if (p.getDiscountPrice() != null
                                    && p.getDiscountPrice().compareTo(java.math.BigDecimal.ZERO) > 0
                                    && p.getDiscountPrice().compareTo(p.getPrice()) < 0) {%>
                        <span class="sale-price" style="font-size:15px;"><%=p.getDiscountPrice()%>₫</span>
                        <span class="old-price" style="font-size:15px;"><%=p.getPrice()%>₫</span>
                        <% } else {%>
                        <%= new java.text.DecimalFormat("#,###").format(p.getPrice())%> đ
                        <% } %>
                    </div>
                </div>
                <%       }
                    }
                } else { %>
                <p>Không có sản phẩm nào!</p>
                <% } %>
                </div>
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
