<%@ include file="header.jsp" %>
<%-- 
    Document   : cart
    Created on : Jul 15, 2025, 8:21:07 PM
    Author     : nathv
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("userEmail") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<!--
Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Html.html to edit this template
-->
<html>
    <head>
        <link rel="stylesheet" href="style.css" />
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" />
        <title>TODO supply a title</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            /* Xóa border debug */
            #cart-table td, #cart-table th {
                min-width: 80px !important;
                min-height: 40px !important;
                font-size: 18px !important;
                padding: 8px !important;
            }
        </style>
    </head>
    <body>
        <%@ include file="header.jsp" %>
       
            <aside class="sidebar closed" id="sidebar">
                <h2>MENU</h2>
                <ul>
                    <li onclick="window.location.href = 'home.jsp'"><i class="ri-home-3-line"></i>Trang chủ</li>
                    <li onclick="window.location.href = 'UserInfoByEmailServlet'"><i class="ri-user-line"></i>Thông tin cá nhân</li>
                    <li><i class="ri-mail-line"></i>Tin nhắn</li>
                    <li onclick="window.location.href = 'cart.jsp'"><i class="ri-archive-line"></i>Giỏ hàng</li>
                    <li><i class="ri-calendar-event-line"></i>Sự kiện</li>
                        <c:if test="${sessionScope.userRole == 'admin'}">
                        <li onclick="window.location.href = 'ADMIN.jsp'"><i class="ri-admin-line"></i>Quản lý</li>
                        </c:if>
                </ul>
            </aside>
      
        <!-- CART -->
        <section class="cart">
            <div class="container">
                <div class="cart-top-wrap">
                    <div class="cart-top">
                        <div class="cart-top-cart cart-top-item">
                            <i class="fa-solid fa-cart-shopping " style="color: #f22b07;"></i>
                        </div>
                        <div class="cart-top-map cart-top-item">
                            <i class="fa-solid fa-location-dot " style="color: #ee1742;"></i>
                        </div>
                        <div class="cart-top-monney cart-top-item">
                            <i class="fa-solid fa-money-check-dollar " style="color: #1e3c71;"></i>
                        </div>
                    </div>
                </div>
            </div>
            <div class="container">
                <div class="cart-content row">
                    <div class="cart-content-left">
                        <table id="cart-table">
                            <thead>
                                <tr>
                                    <th>Hàng</th>
                                    <th>Tên</th>
                                    <th>Loại</th>
                                    <th>Số lượng</th>
                                    <th>Giá</th>
                                    <th>Xoá</th>
                                </tr>
                            </thead>
                            <tbody id="cart-body">
                                <!-- Sản phẩm sẽ được render động ở đây -->
                            </tbody>
                        </table>
                    </div>
                    <div class="cart-content-right">
                        <table>
                            <tr>
                                <th colspan="2">Tổng hàng</th>
                            </tr>
                            <tr>
                                <td>Số lượng</td>
                                <td id="total-quantity">0</td>
                            </tr>
                            <tr>
                                <td>Tổng giá</td>
                                <td><p id="total-price">0<sup>đ</sup></p></td>
                            </tr>
                            <tr>
                                <td>Giá hiện tại</td>
                                <td><p style=" color: black; font-weight: bold;" id="provisional">0<sup>đ</sup></p></td>
                            </tr>
                        </table>

                        <div class="cart-content-right-button">
                            <button onclick="window.location.href = 'category.jsp'">Tiếp tục mua sắm </button>
                            <button id="checkoutBtn">Thanh toán </button>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <script>
            // Render giỏ hàng từ localStorage
            function renderCart() {
                const cart = JSON.parse(localStorage.getItem("cart")) || [];
                const cartBody = document.getElementById("cart-body");
                cartBody.innerHTML = "";
                let totalQuantity = 0;
                let totalPrice = 0;
                cart.forEach((item, idx) => {
                    totalQuantity += item.quantity;
                    totalPrice += item.price * item.quantity;
                    cartBody.innerHTML += "<tr>"
                            + "<td><img src='" + item.image + "' alt='' width='60'></td>"
                            + "<td>" + item.name + "</td>"
                            + "<td>" + (item.species ? item.species : "") + "</td>"
                            + "<td><input type='number' min='1' value='" + item.quantity + "' data-idx='" + idx + "' class='cart-qty-input' style='width:50px;'></td>"
                            + "<td>" + item.price.toLocaleString() + "<sup>đ</sup></td>"
                            + "<td><button class='cart-delete-btn' data-idx='" + idx + "'>x</button></td>"
                            + "</tr>";
                });
                document.getElementById("total-quantity").textContent = totalQuantity;
                document.getElementById("total-price").innerHTML = totalPrice.toLocaleString() + "<sup>đ</sup>";
                document.getElementById("provisional").innerHTML = totalPrice.toLocaleString() + "<sup>đ</sup>";
                // Ưu đãi
                let missing = 500000 - totalPrice;
                document.getElementById("missing-amount").textContent = missing > 0 ? missing.toLocaleString() + " đ" : "0 đ";
                // Cập nhật số lượng trên header
                const cartCount = document.getElementById("cart-count");
                if (cartCount)
                    cartCount.textContent = totalQuantity;
            }
            // Xử lý thay đổi số lượng
            function handleQtyChange(e) {
                if (!e.target.classList.contains("cart-qty-input"))
                    return;
                const idx = e.target.dataset.idx;
                let cart = JSON.parse(localStorage.getItem("cart")) || [];
                let val = parseInt(e.target.value);
                if (val < 1)
                    val = 1;
                cart[idx].quantity = val;
                localStorage.setItem("cart", JSON.stringify(cart));
                renderCart();
            }
            // Xử lý xóa sản phẩm
            function handleDelete(e) {
                if (!e.target.classList.contains("cart-delete-btn"))
                    return;
                const idx = e.target.dataset.idx;
                let cart = JSON.parse(localStorage.getItem("cart")) || [];
                const productId = cart[idx].id;
                // Xóa ở localStorage
                cart.splice(idx, 1);
                localStorage.setItem("cart", JSON.stringify(cart));
                renderCart();
                // Gọi API xóa ở database (shopping_cart)
                fetch('/DataNetStore/shoppingcart?productId=' + productId, {
                    method: 'DELETE'
                })
                        .then(res => res.json())
                        .then(data => {
                            if (!data.success) {
                                alert("Lỗi khi xóa trên server: " + (data.error || 'Không rõ nguyên nhân'));
                            }
                        })
                        .catch(err => {
                            alert("Lỗi kết nối server: " + err.message);
                        });
                // Nếu giỏ hàng rỗng, xóa luôn đơn hàng (nếu có)
                if (cart.length === 0) {
                    const orderId = localStorage.getItem("last_order_id");
                    if (orderId) {
                        fetch('/DataNer/order?order_id=' + orderId, {
                            method: 'DELETE'
                        })
                                .then(res => res.json())
                                .then(data => {
                                    if (data.success) {
                                        localStorage.removeItem("last_order_id");
                                    }
                                });
                    }
                }
            }
            document.getElementById("cart-body").addEventListener("input", handleQtyChange);
            document.getElementById("cart-body").addEventListener("click", handleDelete);
            // Render khi load trang
            window.addEventListener("DOMContentLoaded", renderCart);
            // Xử lý nút thanh toán
            const checkoutBtn = document.getElementById("checkoutBtn");
            if (checkoutBtn) {
                checkoutBtn.addEventListener("click", function () {
                    window.location.href = "delivery.jsp";
                });
            }
        </script>
        <script>
            document.addEventListener("DOMContentLoaded", function () {
                const menuBtn = document.querySelector(".menu-btn");
                const sidebar = document.querySelector(".sidebar");

                if (menuBtn && sidebar) {
                    menuBtn.addEventListener("click", function () {
                        sidebar.classList.toggle("closed");
                    });
                } else {
                    console.warn("Không tìm thấy .menu-btn hoặc .sidebar");
                }
            });
        </script>

        <%@ include file="footer.jsp" %>
    </body>
</html>

