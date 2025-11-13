<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("userRole") == null || !session.getAttribute("userRole").equals("admin")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Thêm Nhân Viên</title>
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
            .btn-primary {
                background-color: #23272b;
                border-color: #23272b;
                color: white;
            }

            .btn-primary:hover {
                background-color: #23272b;
                border-color: #23272b;
            }
            .form-container {
                padding: 30px;
                background: #fff;
                border-radius: 8px;
                margin-top: 40px;
                box-shadow: 0 0 10px rgba(0,0,0,0.1);
            }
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
                        <!-- Quản lý nhân viên -->
                        <li>
                            <a data-bs-toggle="collapse" href="#staffMenu" role="button" aria-expanded="false" aria-controls="staffMenu">
                                <i class="fa-solid fa-users"></i> Quản lý nhân viên <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="staffMenu">
                                <a href="addstaff.jsp">Thêm nhân viên</a>
                                <a href="viewstaff">Xem thông tin nhân viên</a>
                            </div>
                        </li>

                        <!-- Quản lý khách hàng -->
                        <li><a href="informationuser.jsp"><i class="fa-solid fa-user-group"></i> Quản lý khách hàng</a></li>

                        <!-- Quản lý sản phẩm -->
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
                        <!-- Quản lý nhà cung cấp -->
                        <li>
                            <a data-bs-toggle="collapse" href="#supplierMenu" role="button" aria-expanded="false" aria-controls="supplierMenu">
                                <i class="fa-solid fa-truck"></i> Nhà cung cấp <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="supplierMenu">
                                <a href="addsupplier.jsp">Thêm nhà cung cấp</a>
                                <a href="viewsupplier">Xem nhà cung cấp</a>
                            </div>
                        </li>

                        <!-- Quản lý kho hàng -->
                        <li>
                            <a data-bs-toggle="collapse" href="#inventoryMenu" role="button" aria-expanded="false" aria-controls="inventoryMenu">
                                <i class="fa-solid fa-warehouse"></i> Kho hàng <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="inventoryMenu">
                                <a href="viewinventory">Xem sản phẩm trong kho</a>
                                <a href="addinventory">Nhập kho</a>
                            </div>
                        </li>

                        <!-- Quản lý đơn hàng -->
                        <li>
                            <a data-bs-toggle="collapse" href="#orderMenu" role="button" aria-expanded="false" aria-controls="orderMenu">
                                <i class="fa-solid fa-file-invoice"></i> Quản lý đơn hàng (<%= request.getAttribute("totalOrders") != null ? request.getAttribute("totalOrders") : 0%>) <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="orderMenu">
                                <a href="/DataNetStore/orders">📋 Danh sách đơn hàng</a>
                                <a href="/DataNetStore/orders?status=delivered">✅ Đơn hàng đã giao</a>
                                <a href="/DataNetStore/orders?status=return">↩️ Trả hàng</a>
                            </div>
                        </li>
                        <!-- Quản lý hóa đơn -->
                        <li><a href="invoiceList.jsp">Quản lý hóa đơn</a></li>

                        <!-- Báo cáo -->
                        <li><a href="report.jsp"><i class="fa-solid fa-chart-pie"></i> Báo cáo doanh thu</a></li>
                        <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a></li>
                    </ul>
                </div>

                <!-- Main content -->
                <div class="col-md-10 main-content">
                    <div class="form-container col-md-8 mx-auto">
                        <h3 class="text-center mb-4">Thêm Nhân Viên</h3>
                        <form method="post" action="addstaff">
                            <div class="mb-3">
                                <label for="username" class="form-label">Tên đăng nhập</label>
                                <input type="text" class="form-control" name="username" id="username" required>
                            </div>

                            <div class="mb-3">
                                <label for="email" class="form-label">Email</label>
                                <input type="email" class="form-control" name="email" id="email" required>
                            </div>

                            <div class="mb-3">
                                <label for="password" class="form-label">Mật khẩu</label>
                                <input type="password" class="form-control" name="password" id="password" required>
                            </div>

                            <div class="mb-3">
                                <label for="full_name" class="form-label">Họ và tên</label>
                                <input type="text" class="form-control" name="full_name" id="full_name">
                            </div>

                            <div class="mb-3">
                                <label for="phone" class="form-label">Số điện thoại</label>
                                <input type="text" class="form-control" name="phone" id="phone">
                            </div>

                            <div class="mb-3">
                                <label for="address" class="form-label">Địa chỉ</label>
                                <input type="text" class="form-control" name="address" id="address">
                            </div>

                            <div class="mb-3">
                                <label for="role" class="form-label">Vai trò</label>
                                <select class="form-select" name="role" id="role" required>
                                    <option value="Admin">Admin</option>
                                    <option value="Staff">Staff</option>
                                    <option value="Customer">Customer</option>
                                </select>
                            </div>
                            <%
                                String message = (String) request.getAttribute("message");
                                if (message != null) {
                            %>
                            <div style="color: green;"><%= message%></div>
                            <%
                                }
                            %>

                            <div class="text-center">
                                <button type="submit" class="btn btn-primary">Thêm nhân viên</button>
                                <a href="ADMIN.jsp" class="btn btn-secondary">Quay lại</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
