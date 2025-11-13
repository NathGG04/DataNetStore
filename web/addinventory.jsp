<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="Model.Category" %>
<%@ page import="Model.Brands" %>
<%@ page import="Model.Supplier" %>
<%
    List<Model.Category> categories = (List<Model.Category>)request.getAttribute("categories");
    List<Model.Brands> brands = (List<Model.Brands>)request.getAttribute("brands");
    List<Model.Supplier> suppliers = (List<Model.Supplier>)request.getAttribute("suppliers");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Nhập kho</title>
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
            .sidebar .email-info {
                font-size: 14px;
                margin-bottom: 20px;
                font-style: italic;
            }
            .btn-success{
                background-color: #23272b;
                border-color: #23272b;
                color: white;
            }
            .btn-success:hover{
                background-color: #00ff00;
                border-color: #00ff00;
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
                <li><a href="#"><i class="fa-solid fa-sliders"></i> Điều khiển</a></li>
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
                        <i class="fa-solid fa-file-invoice"></i> Quản lý đơn hàng <i class="fa-solid fa-chevron-down float-end"></i>
                    </a>
                    <div class="collapse" id="orderMenu">
                        <a href="/DataNetStore/orders">📋 Danh sách đơn hàng</a>
                        <a href="/DataNetStore/orders?status=delivered">✅ Đơn hàng đã giao</a>
                        <a href="/DataNetStore/orders?status=return">↩️ Trả hàng</a>
                    </div>
                </li>
                <li><a href="invoiceList.jsp"><i class="fa-solid fa-file-invoice"></i> Quản lý hóa đơn</a></li>
                <!-- Báo cáo -->
                <li><a href="report.jsp"><i class="fa-solid fa-chart-pie"></i> Báo cáo doanh thu</a></li>
                
                <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a></li>
            </ul>
        </div>
        <!-- Main content -->
        <div class="col-md-10 main-content">
            <h2 class="text-center mb-4">Nhập kho</h2>
            <div class="form-container">
                <form action="addinventory" method="post" enctype="multipart/form-data">
                    <label for="product_name">Tên sản phẩm:</label>
                    <input type="text" id="product_name" name="product_name" class="form-control" required>

                    <label for="description">Mô tả:</label>
                    <textarea id="description" name="description" rows="2" class="form-control"></textarea>

                    <label for="price">Giá:</label>
                    <input type="number" id="price" name="price" step="0.01" class="form-control" required>

                    <label for="discount_price">Giá khuyến mãi:</label>
                    <input type="number" id="discount_price" name="discount_price" step="0.01" class="form-control">

                    <label for="stock_quantity">Số lượng tồn kho:</label>
                    <input type="number" id="stock_quantity" name="stock_quantity" min="0" class="form-control" required>

                    <label for="sku">SKU:</label>
                    <input type="text" id="sku" name="sku" class="form-control">

                    <label for="ingredients">Thành phần:</label>
                    <input type="text" id="ingredients" name="ingredients" class="form-control">

                    <label for="category_id">Danh mục:</label>
                    <select id="category_id" name="category_id" class="form-select" required>
                        <option value="">-- Chọn danh mục --</option>
                        <% if (categories != null) {
                               for (Model.Category cat : categories) { %>
                            <option value="<%=cat.getCategoryId()%>"><%=cat.getCategoryName()%></option>
                        <%   }
                           } %>
                    </select>

                    <label for="brand_name">Thương hiệu:</label>
                    <input list="brandList" id="brand_name" name="brand_name" class="form-control" required>
                    <datalist id="brandList">
                        <% if (brands != null) {
                               for (Model.Brands b : brands) { %>
                            <option value="<%=b.getBrandName()%>">
                        <%   }
                           } %>
                    </datalist>

                    <label for="status">Trạng thái:</label>
                    <input type="text" id="status" name="status" value="active" class="form-control">

                    <label for="rating_average">Rating trung bình:</label>
                    <input type="number" id="rating_average" name="rating_average" step="0.1" value="0" class="form-control">

                    <label for="review_count">Số lượng đánh giá:</label>
                    <input type="number" id="review_count" name="review_count" value="0" class="form-control">

                    <label for="imageUrl">Ảnh đại diện (imageUrl):</label>
                    <input type="file" id="imageUrl" name="imageUrl" class="form-control">

                    <label for="imageUrls">Ảnh phụ (nhiều ảnh):</label>
                    <input type="file" id="imageUrls" name="imageUrls" multiple class="form-control">

                    <label for="supplier_id">Nhà cung cấp:</label>
                    <select id="supplier_id" name="supplier_id" class="form-select" required>
                        <option value="">-- Chọn nhà cung cấp --</option>
                        <% if (suppliers != null) {
                               for (Model.Supplier s : suppliers) { %>
                            <option value="<%=s.getSupplierId()%>"><%=s.getSupplierName()%></option>
                        <%   }
                           } %>
                    </select>

                    <label for="import_date">Ngày nhập:</label>
                    <input type="date" id="import_date" name="import_date" class="form-control" required>

                    <div class="text-center mt-3">
                        <button type="submit" class="btn btn-success">Nhập kho</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 
 