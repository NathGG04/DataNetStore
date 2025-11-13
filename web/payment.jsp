<%-- 
    Document   : payment
    Created on : Jul 15, 2025, 8:21:26 PM
    Author     : nathv
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!--
Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Html.html to edit this template
-->
<html>
    <head>
        <link rel="stylesheet" href="style.css" />
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" />
        <title>Thanh toán</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>
    <body>
<%
    if (session.getAttribute("userEmail") == null) {
        // Không chuyển hướng, vẫn cho thanh toán guest, chỉ hiển thị LOGIN
    }
%>
<%@ include file="header.jsp" %>
        <section class="payment">
            <div class="container">
                <div class="payment-top-wrap">
                    <div class="payment-top">
                        <div class="payment-top-payment payment-top-item">
                            <i class="fa-solid fa-cart-shopping " style="color: #f22b07;"></i>
                        </div>
                        <div class="payment-top-map payment-top-item">
                            <i class="fa-solid fa-location-dot " style="color: #ee1742;"></i>
                        </div>
                        <div class="payment-top-monney payment-top-item">
                            <i class="fa-solid fa-money-check-dollar " style="color: #1e3c71;"></i>
                        </div>
                    </div>
                </div>
            </div>
            <div class="container">
                <div class="payment-content row">
                    <div class="payment-content-left">
                        <div class="payment-content-left-method-delivery">
                            <p style="font-weight: bold;">Phương thức giao hàng</p>
                            <div class="payment-content-left-method-delivery-item">
                                <input type="radio">
                                <label for="">Express</label>
                            </div>
                        </div>
                        <div class="payment-content-left-method-payment">
                            <p style="font-weight: bold;">Phương thức thanh toán</p>
                            <p>Mọi giao dịch được bảo mật</p>
                            <div class="payment-content-left-method-payment-item">
                                <input name="method-payment" type="radio">
                                <label for="thanh toan bang the tin dung "></label>
                            </div>
                            <div class="payment-content-left-method-payment-item img">
                                <img src="image/visa.jpg" alt="">
                            </div>
                            <div class="payment-content-left-method-payment-item">
                                <input name="method-payment" type="radio">
                                <label for="">Thanh toán bằng thẻ ATM</label>
                            </div>
                            <div class="payment-content-left-method-payment-item">
                                <img src="image/bank.png" alt="">
                            </div>
                            <div class="payment-content-left-method-payment-item">
                                <input name="method-payment" type="radio">
                                <label for="">Thanh toán bằng ví trả ngay</label>
                            </div>
                            <div class="payment-content-left-method-payment-item">
                                <img src="image/pay.png" alt="">
                            </div>
                            <div class="payment-content-left-method-payment-item">
                                <input name="method-payment" type="radio">
                                <label for="">Thu tiền tận nơi </label>
                            </div>
                        </div>
                        
                    </div>
                </div>
                <div class="payment-content-right-payment">
                    <button id="payBtn">TIẾP TỤC THANH TOÁN</button>
                </div>
            </div>
            
        </section>
        
        
        
         <!-- footer -->
        <%@ include file="footer.jsp" %>
          <script src="JS.js"></script>
          <script>
            const product = JSON.parse(localStorage.getItem("paymentProduct"));
if (product) {
    console.log("Sản phẩm cần thanh toán:", product);
    // Bạn có thể hiển thị product.name, product.price, product.quantity,...
}
   
          </script>
          <script>
// Sự kiện thanh toán
document.addEventListener("DOMContentLoaded", function() {
    const payBtn = document.getElementById("payBtn");
    if (payBtn) {
        payBtn.addEventListener("click", function(e) {
            e.preventDefault();
            // Lấy phương thức thanh toán
            let payment_method = "";
            const radios = document.getElementsByName("method-payment");
            for (let r of radios) {
                if (r.checked) {
                    payment_method = r.nextElementSibling ? r.nextElementSibling.innerText.trim() : "";
                }
            }
            const orderId = localStorage.getItem("last_order_id");
            if (!orderId) {
                alert("Không tìm thấy đơn hàng để thanh toán!");
                return;
            }
            if (!payment_method) {
                alert("Vui lòng chọn phương thức thanh toán!");
                return;
            }
            // Gọi API cập nhật trạng thái đơn hàng
            fetch("order", {
                method: "PUT",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                    order_id: parseInt(orderId),
                    payment_status: "paid",
                    status: "confirmed",
                    payment_method: payment_method
                })
            })
            .then(res => res.json())
            .then(updateData => {
                if (updateData.success) {
                    alert("Đã cập nhật trạng thái đơn hàng thành công!");
                    localStorage.removeItem("cart");
                    localStorage.removeItem("shipping_address");
                    localStorage.removeItem("last_order_id");
                    // Chuyển sang trang hóa đơn, truyền order_id qua URL
                    window.location.href = "order.jsp?order_id=" + parseInt(orderId);
                } else {
                    alert("Cập nhật trạng thái đơn hàng thất bại: " + (updateData.message || "Lỗi không xác định"));
                }
            })
            .catch(err => {
                alert("Lỗi kết nối server!");
            });
        });
    }
});
</script>
    </body>
</html>
