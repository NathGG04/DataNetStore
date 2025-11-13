<%@page contentType="text/html; charset=UTF-8"%>
<%@ page import="Model.Product" %>
<%
    Product p = (Product) request.getAttribute("product");
    String error = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chỉnh sửa sản phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h3 class="mb-4 text-center text-primary">🛠️ Chỉnh sửa sản phẩm</h3>

    <% if (error != null) { %>
        <div class="alert alert-danger text-center"><%= error %></div>
    <% } %>

    <% if (p == null) { %>
        <div class="alert alert-warning text-center">Không tìm thấy sản phẩm! 😢</div>
        <a href="product?action=view" class="btn btn-secondary">↩️ Quay lại danh sách</a>
    <% } else { %>
    <form action="product?action=update" method="post" enctype="multipart/form-data">
        <input type="hidden" name="productId" value="<%= p.getProductId() %>">

        <div class="row mb-3">
            <div class="col">
                <label class="form-label">Tên sản phẩm</label>
                <input type="text" class="form-control" name="productName" value="<%= p.getProductName() %>" required>
            </div>
            <div class="col">
                <label class="form-label">SKU</label>
                <input type="text" class="form-control" name="sku" value="<%= p.getSku() %>">
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label">Mô tả</label>
            <textarea class="form-control" name="description" rows="3"><%= p.getDescription() %></textarea>
        </div>

        <div class="row mb-3">
            <div class="col">
                <label class="form-label">Giá</label>
                <input type="number" step="0.01" class="form-control" name="price" value="<%= p.getPrice() %>" required>
            </div>
            <div class="col">
                <label class="form-label">Giá giảm</label>
                <input type="number" step="0.01" class="form-control" name="discountPrice" value="<%= p.getDiscountPrice() %>">
            </div>
        </div>

        <div class="row mb-3">
            <div class="col">
                <label class="form-label">Tồn kho</label>
                <input type="number" class="form-control" name="stockQuantity" value="<%= p.getStockQuantity() %>">
            </div>
            <div class="col">
                <label class="form-label">Danh mục (ID)</label>
                <input type="number" class="form-control" name="categoryId" value="<%= p.getCategoryId() %>">
            </div>
            <div class="col">
                <label class="form-label">Thương hiệu (ID)</label>
                <input type="number" class="form-control" name="brandId" value="<%= p.getBrandId() %>">
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label">Thành phần</label>
            <textarea class="form-control" name="ingredients"><%= p.getIngredients() %></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">Đường dẫn ảnh</label>
            <input type="text" class="form-control" name="imageUrl" value="<%= p.getImageUrl() %>">
        </div>

        <div class="row mb-3">
            <div class="col">
                <label class="form-label">Trạng thái</label>
                <input type="text" class="form-control" name="status" value="<%= p.getStatus() %>">
            </div>
            <div class="col">
                <label class="form-label">Rating trung bình</label>
                <input type="number" step="0.1" class="form-control" name="ratingAverage" value="<%= p.getRatingAverage() %>">
            </div>
            <div class="col">
                <label class="form-label">Số lượng đánh giá</label>
                <input type="number" class="form-control" name="reviewCount" value="<%= p.getReviewCount() %>">
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label">Thời gian tạo</label>
            <input type="text" class="form-control" name="createdAt" value="<%= p.getCreatedAt() %>" readonly>
        </div>

        <div class="d-flex justify-content-center mt-4">
            <button type="submit" class="btn btn-primary me-2">💾 Cập nhật sản phẩm</button>
            <a href="viewProduct" class="btn btn-secondary">↩️ Quay lại danh sách</a>
        </div>
    </form>
    <% } %>
</div>
</body>
</html>