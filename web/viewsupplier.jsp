<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="Model.Supplier" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách nhà cung cấp</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
       body {
                margin: 0;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .sidebar {
                height: 100vh;
                background-color: #23272b;
                color: #fff;
                padding: 20px;
            }
            .sidebar a {
                display: block;
                color: #fff;
                margin: 10px 0;
                text-decoration: none;
                transition: all 0.2s ease-in-out;
            }
            .sidebar a:hover {
                text-decoration: underline;
                margin-left: 5px;
            }
            .sidebar .collapse a {
                font-size: 14px;
                margin-left: 15px;
            }
            .main-content {
                background-color: #fff;
                padding: 30px;
                height: 100vh;
                overflow-y: auto;
                color: #23272b;
            }
        .sidebar .email-info { font-size: 14px; margin-bottom: 20px; font-style: italic; }
        .table-supplier { background: #fff; border-radius: 12px; box-shadow: 0 2px 8px #e0e0e0; padding: 32px 40px; min-width: 600px; margin: 0 auto; }
        .table th { background: #fff; color: #23272b; padding: 10px; border-bottom: 2px solid #23272b; text-align: center; }
        .table td { padding: 10px; text-align: center; border-bottom: 1px solid #eee; }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <div class="email-info"><i class="fa-regular fa-user"></i> Email: ${sessionScope.userEmail}</div>
            <ul class="list-unstyled">
                <li><a href="home.jsp"><i class="fa-solid fa-cash-register"></i> Bán hàng</a></li>
                <li>
                    <a data-bs-toggle="collapse" href="#staffMenu" role="button" aria-expanded="false" aria-controls="staffMenu">
                        <i class="fa-solid fa-users"></i> Quản lý nhân viên <i class="fa-solid fa-chevron-down float-end"></i>
                    </a>
                    <div class="collapse" id="staffMenu">
                        <a href="addstaff.jsp">Thêm nhân viên</a>
                        <a href="viewstaff">Xem thông tin nhân viên</a>
                    </div>
                </li>
                <li><a href="informationuser.jsp"><i class="fa-solid fa-user-group"></i> Quản lý khách hàng</a></li>
                <li>
                    <a data-bs-toggle="collapse" href="#productMenu" role="button" aria-expanded="false" aria-controls="productMenu">
                        <i class="fa-solid fa-boxes-stacked"></i> Quản lý sản phẩm <i class="fa-solid fa-chevron-down float-end"></i>
                    </a>
                    <div class="collapse" id="productMenu">
                        <a href="addcategory.jsp">Thêm danh mục</a>
                        <a href="addsupplier.jsp">Thêm nhà cung cấp</a>
                        <a href="viewProduct">Danh sách sản phẩm</a>
                    </div>
                </li>
                <li>
                    <a data-bs-toggle="collapse" href="#supplierMenu" role="button" aria-expanded="false" aria-controls="supplierMenu">
                        <i class="fa-solid fa-truck"></i> Nhà cung cấp <i class="fa-solid fa-chevron-down float-end"></i>
                    </a>
                    <div class="collapse" id="supplierMenu">
                        <a href="addsupplier.jsp">Thêm nhà cung cấp</a>
                        <a href="viewsupplier">Xem nhà cung cấp</a>
                    </div>
                </li>
                <li>
                    <a data-bs-toggle="collapse" href="#inventoryMenu" role="button" aria-expanded="false" aria-controls="inventoryMenu">
                        <i class="fa-solid fa-warehouse"></i> Kho hàng <i class="fa-solid fa-chevron-down float-end"></i>
                    </a>
                    <div class="collapse" id="inventoryMenu">
                        <a href="viewinventory">Xem sản phẩm trong kho</a>
                        <a href="addinventory">Nhập kho</a>
                    </div>
                </li>
                <li>
                    <a data-bs-toggle="collapse" href="#orderMenu" role="button" aria-expanded="false" aria-controls="orderMenu">
                        <i class="fa-solid fa-file-invoice"></i> Quản lý đơn hàng <i class="fa-solid fa-chevron-down float-end"></i>
                    </a>
                    <div class="collapse" id="orderMenu">
                        <a href="/DataNetStore/orders">📋 Danh sách đơn hàng</a>
                        <a href="/DataNetStore/orders?status=delivered">✅ Đơn hàng đã giao</a>
                        <a href="/DataNetStore/orders?status=return">↩️ Trả hàng</a>
                    </div>
                </li>
                <li><a href="invoiceList.jsp"><i class="fa-solid fa-file-invoice"></i> Quản lý hóa đơn</a></li>
                <li><a href="report.jsp"><i class="fa-solid fa-chart-pie"></i> Báo cáo doanh thu</a></li>
                <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a></li>
            </ul>
        </div>
        <!-- Main content -->
        <div class="col-md-10 main-content">
            <h2 class="text-center mb-4">Danh sách nhà cung cấp</h2>
            <div class="table-supplier">
                <table class="table">
                    <thead>
                        <tr>
                            <th>Mã nhà cung cấp</th>
                            <th>Tên nhà cung cấp</th>
                            <th>Người liên hệ</th>
                            <th>Email</th>
                            <th>Số điện thoại</th>
                            <th>Địa chỉ</th>
                            <th>Ghi chú</th>
                            <th>Trạng thái</th>
                            <th>Ngày tạo</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<Supplier> suppliers = (List<Supplier>)request.getAttribute("suppliers");
                           if (suppliers != null && !suppliers.isEmpty()) {
                               for (Supplier s : suppliers) { %>
                        <tr>
                            <td><%= s.getSupplierId() %></td>
                            <td><%= s.getSupplierName() %></td>
                            <td><%= s.getContactPerson() %></td>
                            <td><%= s.getEmail() %></td>
                            <td><%= s.getPhone() %></td>
                            <td><%= s.getAddress() %></td>
                            <td><%= s.getNotes() %></td>
                            <td><%= s.getIsActive() == 1 ? "Hoạt động" : "Không hoạt động" %></td>
                            <td><%= s.getCreatedAt() %></td>
                        </tr>
                        <%   }
                           } else { %>
                        <tr><td colspan="9" style="color: #888;">Không có nhà cung cấp nào!</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 