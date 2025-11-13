<%-- 
    Document   : delivery
    Created on : Jul 15, 2025, 8:20:01 PM
    Author     : nathv
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="DAO.CustomerDao, Model.Customer" %>
<%
    if (session.getAttribute("userEmail") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Customer customer = null;
    if (session.getAttribute("userId") != null) {
        try {
            int userId = (int) session.getAttribute("userId");
            CustomerDao customerDao = new CustomerDao();
            customer = customerDao.getCustomerById(userId);
        } catch (Exception e) {
            customer = null;
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Địa chỉ giao hàng</title>
    <link rel="stylesheet" href="style.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" />
</head>
<body>
<%@ include file="header.jsp" %>

       <!-- delivery -->
       <section class="delivery">
           <div class="container">
               <div class="delivery-top-wrap">
                    <div class="delivery-top">
                        <div class="delivery-top-delivery delivery-top-item">
                            <i class="fa-solid fa-cart-shopping " style="color: #f22b07;"></i>
                        </div>
                        <div class="delivery-top-map delivery-top-item">
                            <i class="fa-solid fa-location-dot " style="color: #ee1742;"></i>
                        </div>
                        <div class="delivery-top-monney delivery-top-item">
                            <i class="fa-solid fa-money-check-dollar " style="color: #1e3c71;"></i>
                        </div>
                    </div>
                </div>
           </div>
           <div class="container">
               <div class="delivery-content row">
                   <div class="delivery-content-left">
                       <p> Vui lòng chọn địa chỉ giao hàng </p>
                       <% if (session.getAttribute("userEmail") == null) { %>
                       <div class="delivery-content-left-insign row">
                           <i class="fa-solid fa-right-to-bracket" style="color: #2354a9;"></i>
                           <p> <a href="login.html">Đăng nhập </a> nếu bạn đã có tài khoản DATANET STORE</p>
                       </div>
                       <% } %>
                       <div class="delivery-content-left-le row">
                         
                           <p><span style="font-weight: bold;">Khách lẻ </span> (nếu bạn muốn lưu lại thông tin)</p>
                              <input  name="loaikhach" type="radio" >   
                       </div>
                       <div class="delivery-content-left-dangki row">
                          
                           <p><span style="font-weight: bold;">Đăng kí</span> (tạo mới với tài khoản đăng kí bên dưới )</p>
                             <input  name="loaikhach" type="radio" >   
                       </div>
                       <div class="delivery-content-left-form row">
                           <div class="delivery-content-left-form-item">
                               <label for="">Họ tên  <span style="color: red;">*</span></label>
                               <input type="text" value="<%= customer != null ? customer.getFullName() : "" %>">
                           </div>
                           <div class="delivery-content-left-form-item">
                               <label for="">Điện thoại</label>
                               <input type="text" value="<%= customer != null ? customer.getPhone() : "" %>">
                           </div>
                           <div class="delivery-content-left-form-item">
                               <label for="">Tỉnh/Thành phố</label>
                               <input type="text" value="<%= customer != null ? customer.getCity() : "" %>">
                           </div>
                           <div class="delivery-content-left-form-item">
                               <label for="">Quận</label>
                               <input type="text" value="<%= customer != null ? customer.getDistrict() : "" %>">
                           </div>
                           <div class="delivery-content-left-form-item">
                               <label for="">Phường</label>
                               <input type="text" value="<%= customer != null ? customer.getWard() : "" %>">
                           </div>
                       </div>
                       <div class="delivery-content-left-form-button ">
                           <label for="">Địa chỉ </label>
                               <input type="text" value="<%= customer != null ? customer.getAddress() : "" %>">
                       </div>
                       
                        <div class="delivery-content-left-button row ">
                            <a href="cart.jsp"><p>Quay lại giỏ hàng</p> </a>
                            <button id="delivery-next-btn"><p style="font-weight: bold;"> Thanh toán và giao hàng </p></button>
                       </div>
                   </div>
                   <div class="delivery-content-right">
                       <table style="width:100%">
                           <thead>
                               <tr>
                                   <th>Tên hàng</th>
                                   <th>Giảm giá</th>
                                   <th>Số lượng</th>
                                   <th>Tổng giá</th>
                               </tr>
                           </thead>
                           <tbody id="order-summary-body">
                               <!-- Sản phẩm sẽ được render bằng JS -->
                           </tbody>
                           <tfoot>
                               <tr>
                                   <td style="font-weight: bold;" colspan="3">Tổng</td>
                                   <td style="font-weight: bold;" id="order-total"></td>
                               </tr>
                               <tr>
                                   <td style="font-weight: bold;" colspan="3">Thuế VAT</td>
                                   <td style="font-weight: bold;" id="order-vat"></td>
                               </tr>
                               <tr>
                                   <td style="font-weight: bold;" colspan="3">Tổng tiền hàng</td>
                                   <td style="font-weight: bold;" id="order-grand-total"></td>
                               </tr>
                           </tfoot>
                       </table>
                   </div>
               </div>
           </div>
       </section>
       
       
       
       <!-- footer -->
         <%@ include file="footer.jsp" %>
        <script src="JS.js"></script>
        <script>
// Render thông tin đơn hàng từ localStorage
function renderOrderSummary() {
    const cart = JSON.parse(localStorage.getItem("cart")) || [];
    const tbody = document.getElementById("order-summary-body");
    tbody.innerHTML = "";
    let total = 0;
    cart.forEach(item => {
        let discount = item.discount ? item.discount : "";
        let price = item.price || 0;
        let quantity = item.quantity || 1;
        let itemTotal = price * quantity;
        total += itemTotal;
        tbody.innerHTML += "<tr>"
            + "<td>" + (item.name || "") + "</td>"
            + "<td>" + (discount ? discount : "-") + "</td>"
            + "<td>" + quantity + "</td>"
            + "<td>" + itemTotal.toLocaleString() + "<sup>đ</sup></td>"
            + "</tr>";
    });
    document.getElementById("order-total").innerHTML = total.toLocaleString() + "<sup>đ</sup>";
    let vat = 2000; // Có thể tính động nếu muốn
    document.getElementById("order-vat").innerHTML = vat.toLocaleString() + "<sup>đ</sup>";
    document.getElementById("order-grand-total").innerHTML = (total + vat).toLocaleString() + "<sup>đ</sup>";
}
window.addEventListener("DOMContentLoaded", renderOrderSummary);

// Sự kiện lưu địa chỉ giao hàng và chuyển sang payment.jsp
document.addEventListener("DOMContentLoaded", function() {
    const btn = document.getElementById("delivery-next-btn");
    if (btn) {
        btn.addEventListener("click", function(e) {
            e.preventDefault();
            // Lấy thông tin từ các input
            const inputs = document.querySelectorAll('.delivery-content-left-form-item input');
            const addressInput = document.querySelector('.delivery-content-left-form-button input');
            const name = inputs[0] ? inputs[0].value.trim() : "";
            const phone = inputs[1] ? inputs[1].value.trim() : "";
            const city = inputs[2] ? inputs[2].value.trim() : "";
            const district = inputs[3] ? inputs[3].value.trim() : "";
            const ward = inputs[4] ? inputs[4].value.trim() : "";
            const address = addressInput ? addressInput.value.trim() : "";
            const shipping_address = {
                name, phone, city, district, ward, address
            };
            localStorage.setItem("shipping_address", JSON.stringify(shipping_address));
            // Lấy cart
            const cart = JSON.parse(localStorage.getItem("cart")) || [];
            if (!cart.length) {
                alert("Giỏ hàng trống!");
                return;
            }
            // Gửi đơn hàng lên server
            fetch("order", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                    cart,
                    shipping_address
                })
            })
            .then(res => res.json())
            .then(data => {
                if (data.success && data.order_id) {
                    localStorage.setItem("last_order_id", data.order_id);
                    window.location.href = "payment.jsp";
                } else {
                    alert("Đặt hàng thất bại: " + (data.message || "Lỗi không xác định"));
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
