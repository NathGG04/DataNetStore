<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, Model.Order, DAO.OrderDao, Model.User, DAO.UserDAO, Model.Customer, DAO.CustomerDao, java.util.List, Model.Product, DAO.ProductDao" %>
<%
    String orderIdStr = request.getParameter("order_id");
    Order order = null;
    Customer customer = null;
    List<Product> products = null;
    if (orderIdStr != null) {
        try {
            int orderId = Integer.parseInt(orderIdStr);
            order = new OrderDao().getOrderById(orderId);
            if (order != null) {
                customer = new CustomerDao().getCustomerById(order.getCustomerId());
                products = new OrderDao().getProductsInOrder(orderId);
            }
        } catch(Exception e) { e.printStackTrace(); }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hóa đơn thanh toán</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .invoice-container { max-width: 700px; margin: 40px auto; background: #fff; border-radius: 8px; box-shadow: 0 2px 8px #ccc; padding: 32px; }
        .invoice-title { font-size: 2rem; font-weight: bold; text-align: center; margin-bottom: 24px; }
        .invoice-section { margin-bottom: 18px; }
        .invoice-section h3 { margin-bottom: 8px; color: #1e3c71; }
        .invoice-table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        .invoice-table th, .invoice-table td { border: 1px solid #ddd; padding: 8px; text-align: center; }
        .invoice-table th { background: #f2f2f2; }
        .invoice-total { text-align: right; font-size: 1.2rem; font-weight: bold; margin-top: 12px; }
    </style>
</head>
<body>
     <%@ include file="header.jsp" %>
    <div class="invoice-container">
        <div class="invoice-title">HÓA ĐƠN THANH TOÁN</div>
        <% if (order != null && customer != null) { %>
        <div class="invoice-section">
            <h3>Thông tin đơn hàng</h3>
            <p>Mã đơn hàng: <b><%=order.getOrderId()%></b></p>
            <p>Ngày đặt: <%=order.getOrderDate()%></p>
            <p>Trạng thái: <%=order.getStatus()%></p>
            <p>Phương thức thanh toán: <%=order.getPaymentMethod()%></p>
        </div>
        <div class="invoice-section">
            <h3>Thông tin khách hàng</h3>
            <p>ID khách: <b><%=customer.getCustomerId()%></b></p>
            <p>Họ tên: <%=customer.getName()%></p>
            <p>Email: <%=customer.getEmail()%></p>
            <p>Điện thoại: <%=customer.getPhone()%></p>
        </div>
        <div class="invoice-section">
            <h3>Thông tin giao hàng</h3>
            <p>Địa chỉ: <%=order.getShippingAddress()%></p>
            <p>Điện thoại nhận hàng: <%=order.getShippingPhone()%></p>
        </div>
        <div class="invoice-section">
            <h3>Chi tiết sản phẩm</h3>
            <table class="invoice-table">
                <tr>
                    <th>Tên sản phẩm</th>
                    <th>Số lượng</th>
                    <th>Đơn giá</th>
                    <th>Thành tiền</th>
                </tr>
                <% for (Product p : products) { %>
                <tr>
                    <td><%=p.getProductName()%></td>
                    <td><%=p.getStockQuantity()%></td>
                    <td><%=p.getPrice()%>₫</td>
                    <td><%=p.getPrice().multiply(new java.math.BigDecimal(p.getStockQuantity()))%>₫</td>
                </tr>
                <% } %>
            </table>
            <div class="invoice-total">Tổng tiền: <%=order.getTotalAmount()%>₫</div>
        </div>
        <% } else { %>
            <div style="color:red;text-align:center">Không tìm thấy thông tin hóa đơn!</div>
        <% } %>
    </div>
     <%@ include file="footer.jsp" %>
</body>
</html> 
 
 
 
 
 
 