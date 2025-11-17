<%@page import="Model.Product"%>
<%@page import="DAO.ProductDao"%>
<%@page import="Model.ProductImage"%>
<%@page import="DAO.ProductImageDao"%>
<%-- 
    Document   : products
    Created on : Jul 15, 2025, 8:17:56 PM
    Author     : nathv
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>

<%
    String idStr = request.getParameter("id");
    Product product = null;
    String categoryName = "";
    if (idStr != null) {
        try {
            int id = Integer.parseInt(idStr);
            product = new ProductDao().getProductById(id);
            if (product != null) {
                DAO.CategoryDao catDao = new DAO.CategoryDao();
                Model.Category cat = catDao.getCategoryById(product.getCategoryId());
                if (cat != null) {
                    categoryName = cat.getCategoryName();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    ProductImageDao imgDao = null;
    ProductImage primaryImg = null; // Đổi tên biến thành primaryImg cho rõ ràng
    List<ProductImage> secondaryImages = new java.util.ArrayList<>(); // Danh sách ảnh phụ
    
    try {
        imgDao = new DAO.ProductImageDao();
        if (product != null) {
            // Lấy ảnh chính
            primaryImg = imgDao.getPrimaryImageByProductId(product.getProductId());
            // LẤY DANH SÁCH ẢNH PHỤ
            secondaryImages = imgDao.getSecondaryImagesByProductId(product.getProductId());
        }
    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>
<body>
    <%@ include file="header.jsp" %>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;500;600&display=swap" rel="stylesheet">


    <section class="products">
        <div class="container">
            <nav aria-label="breadcrumb" style="margin-top: 20px;">
                <ol class="breadcrumb" style="background: none; font-size: 1.1rem;">
                  
                  <li class="breadcrumb-item"><a href="home.jsp">Home</a></li>
                        <% if (product != null) {%>
                    <li class="breadcrumb-item"><a href="category.jsp?cat=<%=product.getCategoryId()%>"><%=categoryName%></a></li>
                    <li class="breadcrumb-item active" aria-current="page"><%=product.getProductName()%></li>
                      
                  <% } %>
                </ol>
            </nav>
            <% if (product != null) { %>
            <div class="products-content row">
                <div class="products-content-left row">
                  <div class="products-content-left-big-img col-10">
                        <% if (primaryImg != null) {%>
                        <img id="big-image" src="<%=primaryImg.getImageUrl()%>" alt="<%=primaryImg.getAltText()%>">
                        <% } else { %>
              
                        <img id="big-image" src="image/no-image.png" alt="Không có ảnh đại diện">
                        <% }%>
                    </div>
                    <div class="products-content-left-small-img col-2">
                        <% if (primaryImg != null) {%>
                        <div class="small-img-item active-img">
                            <img src="<%=primaryImg.getImageUrl()%>" alt="<%=primaryImg.getAltText()%>" data-url="<%=primaryImg.getImageUrl()%>">
                        </div>
                        <% } %>
                        <% for (ProductImage secondaryImg : secondaryImages) { %>
                        <div class="small-img-item">
                            <img src="<%=secondaryImg.getImageUrl()%>" alt="<%=secondaryImg.getAltText()%>" data-url="<%=secondaryImg.getImageUrl()%>">
                        </div>
                        <% } %>
                        </div>
                    
                </div>
            <div class="products-content-right">
              
                  <div class="products-name">
                    <h1><%=product.getProductName()%></h1>
                    <p class="status">Mã SKU: <%=product.getSku()%></p>
                    <p class="stock">Số lượng còn lại trong kho: <b><%=product.getStockQuantity()%></b></p>
                </div>
           
                 <div class="products-price">
                    <% if (product.getDiscountPrice() != null && product.getDiscountPrice().compareTo(java.math.BigDecimal.ZERO) > 0 && product.getDiscountPrice().compareTo(product.getPrice()) < 0) {%>
                    <span class="sale-price" style="font-size:30px;"><%=product.getDiscountPrice()%>₫</span>
                    <span class="old-price"><%=product.getPrice()%>₫</span>
                    <% } else {%>
                    <%= new java.text.DecimalFormat("#,###").format(product.getPrice())%> đ
                    <% }%>
                </div>
                <div class="product-sold" style="font-size: 14px; color: #555; margin-top: 5px;">
                Đã bán: <b><%= product.getTotalQuantitySold() %></b>
                     </div>
                <div class="products-options">
                   
                  <p>Phân loại:</p>
                    <div class="options">
                       <%=product.getIngredients()%>
                        </div>
                </div>
                <div class="products-quantity">
                    <p>Số lượng:</p>
                
                    <div class="quantity-box">
                        <button id="qty-minus">-</button>
                        <input type="number" class="quantity-input" value="1" min="1" max="<%=product.getStockQuantity()%>">
                        <button id="qty-plus">+</button>
                
                    </div>
                </div>
                <div class="buy-buttons">
                    <button class="buy-now" id="buyNowBtn">Mua Ngay</button>
                    <button class="add-to-cart"><i class="fa-solid fa-cart-shopping" style="color: #fff;"></i> Thêm vào giỏ hàng</button>
           
                 </div>
                <div id="stock-warning" style="color:red;margin-top:8px;display:none"></div>
                <div class="products-content-right-button">
                    <div class="products-content-right-button-content-big">
                        <div class="products-content-right-button-content-title row">
             
                            <div class="products-content-right-button-content-item" data-tab="product">Mô tả sản phẩm</div>
                        </div>
                        <div class="products-content-right-button-content">
                            <div class="tab-content" data-tab="product">
 
                                <%=product.getDescription()%>
                            </div>
                        </div>
                 
                   </div>
                </div>
            </div>
        </div>
        </div>

        <% } else { %>
        <p>Không tìm thấy sản phẩm!</p>
        <% } %>
    </section>
    <section class="product-related container">
        <div 
class="product-related-tittle">
            <p> Sản phẩm liên quan </p>
        </div>
        <div class="products-content row">
            <%-- Hiển thị sản phẩm liên quan động theo danh mục --%>
            <%
                if (product != null) {
          
                    List<Product> relatedProducts = new ProductDao().getProductsByCategory(product.getCategoryId());
                    ProductImageDao imgDaoRelated = new ProductImageDao();
                 for (Product p : relatedProducts) {
                        if (p.getProductId() == product.getProductId()) {
                            continue;
                     // Không hiển thị chính nó
                        }
                        ProductImage imgRelated = imgDaoRelated.getPrimaryImageByProductId(p.getProductId());
                     String imgUrl = (imgRelated != null && imgRelated.getImageUrl() != null && !imgRelated.getImageUrl().isEmpty()) ? imgRelated.getImageUrl() : "image/no-image.png";
                     %>
            <div class="product-related-item">
                <a href="products.jsp?id=<%= p.getProductId()%>">
                    <img src="<%= imgUrl%>" alt="">
                    <h1><%= p.getProductName()%></h1>
                    <p><%= p.getPrice()%><sup>đ</sup></p>
    
                 </a>
            </div>
            <%      }
                }
            %>
        </div>
    </section>
    <br>
    <br>
    <%@ include file="footer.jsp" %>
    <script >
        const stockQuantity = <%=product.getStockQuantity()%>;
        const qtyInput = document.querySelector('.quantity-input');
        const minusBtn = document.getElementById('qty-minus');
        const plusBtn = document.getElementById('qty-plus');
        const addToCartBtn = document.querySelector('.add-to-cart');
        const buyNowBtn = document.getElementById('buyNowBtn');
        const stockWarning = document.getElementById('stock-warning');
        const contextPath="<%= request.getContextPath()%>";
        function updateButtonState() {
            const qty = parseInt(qtyInput.value);
            if (stockQuantity === 0) {
                addToCartBtn.disabled = true;
                buyNowBtn.disabled = true;
                stockWarning.style.display = 'block';
                stockWarning.textContent = 'Sản phẩm đã hết hàng!';
                } else if (qty > stockQuantity) {
                addToCartBtn.disabled = true;
                buyNowBtn.disabled = true;
                stockWarning.style.display = 'block';
                stockWarning.textContent = 'Số lượng đặt vượt quá số lượng còn trong kho!';
                } else {
                addToCartBtn.disabled = false;
                buyNowBtn.disabled = false;
                stockWarning.style.display = 'none';
            }
        }

        qtyInput.addEventListener('input', updateButtonState);
        minusBtn.addEventListener('click', function () {
            let val = parseInt(qtyInput.value);
            if (val > 1) {
                qtyInput.value = val - 1;
                updateButtonState();
            }
        });
        plusBtn.addEventListener('click', function () {
            let val = parseInt(qtyInput.value);
            if (val < stockQuantity) {
                qtyInput.value = val + 1;
                updateButtonState();
            }
        });
        // Kiểm tra khi bấm add to cart
        addToCartBtn.addEventListener('click', function (e) {
            const qty = parseInt(qtyInput.value);
            if (stockQuantity === 0) {
                stockWarning.style.display = 'block';
                stockWarning.textContent = 'Sản phẩm đã hết hàng!';
           
                 e.preventDefault();
                return;
            }
            if (qty > stockQuantity) {
                stockWarning.style.display = 'block';
                stockWarning.textContent = 'Số lượng đặt vượt quá số lượng còn trong kho!';
      
                    e.preventDefault();
                return;
            }
            // Lấy dữ liệu từ JSP
            const productId = Number('<%= product != null ? product.getProductId() : "0"%>');
            const price = <%= product != null ? (product.getDiscountPrice() != null 
                && product.getDiscountPrice().compareTo(java.math.BigDecimal.ZERO) > 0 && product.getDiscountPrice().compareTo(product.getPrice()) < 0 ? product.getDiscountPrice() : product.getPrice()) : 0%>;
             const image = '<%= primaryImg != null && primaryImg.getImageUrl() != null ? primaryImg.getImageUrl() : "image/no-image.png"%>';
            // Tạo object product JS
            const product = {
                id: productId,
                name: "<%= product != null ? product.getProductName().replace("\"", "\\\"").replace("'", "\\'") : ""%>",
                price: price,
                quantity: qty,
    
                 image: image,
                species: ""
            };
            let cart = JSON.parse(localStorage.getItem("cart")) || [];
            const existing = cart.find(p => p.id === product.id);
             if (existing) {
                existing.quantity += product.quantity;
                 } else {
                cart.push(product);
             }
            localStorage.setItem("cart", JSON.stringify(cart));
            fetch(contextPath+'/shoppingcart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: 'productId=' + encodeURIComponent(productId) + '&quantity=' + encodeURIComponent(qty)
     
                })
                    .then(res => {
                        const contentType = res.headers.get("content-type");
                        if (contentType && contentType.indexOf("application/json") !== -1) {
              
                          return res.json();
                        } else {
                            return res.text().then(text => {
                            
                                throw new Error("Server trả về không phải JSON: " + text);
                            });
                        }
                    })
              
                    .then(data => {
                        if (data.success) {
                            alert("Đã thêm vào giỏ hàng!");
                        } else {
        
                            alert("Lỗi khi lưu vào giỏ hàng: " + (data.error ||
                            'Không rõ nguyên nhân'));
                        }
                    })
                    .catch(err => {
                        alert("Lỗi kết nối server: " + err.message);
                    });
            // Cập nhật số lượng trên header
            const cartCount = document.getElementById("cart-count");
            if (cartCount) {
                const totalQuantity = cart.reduce((sum, item) => sum + item.quantity, 0);
                cartCount.textContent = totalQuantity;
            }
        });
        buyNowBtn.addEventListener('click', function (e) {
            const qty = parseInt(qtyInput.value);
            if (stockQuantity === 0) {
                stockWarning.style.display = 'block';
                stockWarning.textContent = 'Sản phẩm đã hết hàng!';
                e.preventDefault();
          
                    return;
            }
            if (qty > stockQuantity) {
                stockWarning.style.display = 'block';
                stockWarning.textContent = 'Số lượng đặt vượt quá số lượng còn trong kho!';
                e.preventDefault();
     
                    return;
            }
            // Lấy dữ liệu từ JSP
            const productId = Number('<%= product != null ? product.getProductId() : "0"%>');
            const price = <%= product != null ? (product.getDiscountPrice() != null && product.getDiscountPrice().compareTo(java.math.BigDecimal.ZERO) > 0 && product.getDiscountPrice().compareTo(product.getPrice()) < 0 ? product.getDiscountPrice() : product.getPrice()) : 0%>;
  
                  const image = '<%= primaryImg != null && primaryImg.getImageUrl() != null ?
                primaryImg.getImageUrl() : "image/no-image.png"%>';
        <% String jsProductName = product != null ?
                product.getProductName().replace("'", "\\'") : "";%>
            // Tạo object product JS
            const product = {
                id: productId,
                name: '<%= jsProductName%>',
                price: price,
              
                quantity: qty,
                image: image,
                species: ""
            };
            // Lưu vào localStorage chỉ sản phẩm này (mua ngay)
            localStorage.setItem("cart", JSON.stringify([product]));
            // Có thể gọi API lưu vào DB nếu muốn đồng bộ
            fetch(contextPath+'/shoppingcart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
     
                   body: 'productId=' + encodeURIComponent(productId) + '&quantity=' + encodeURIComponent(qty)
            });
            // Chuyển sang trang nhập địa chỉ giao hàng
            window.location.href = "delivery.jsp";
        });
        // Khi load trang kiểm tra luôn
        updateButtonState();
        
        // Thêm JS để xử lý khi click ảnh phụ
        document.querySelectorAll('.small-img-item img').forEach(item => {
            item.addEventListener('click', event => {
                const bigImage = document.getElementById('big-image');
                const newSrc = event.target.getAttribute('data-url');
                
                // Cập nhật ảnh lớn
                bigImage.src = newSrc;
                
                // Cập nhật class 'active-img'
                document.querySelectorAll('.small-img-item').forEach(smallItem => {
                    smallItem.classList.remove('active-img');
                });
                event.target.closest('.small-img-item').classList.add('active-img');
            });
        });
        
    </script>
    <script>
        window.addEventListener("DOMContentLoaded", function () {
            const cart = JSON.parse(localStorage.getItem("cart")) || [];
            const cartCount = document.getElementById("cart-count");
            if (cartCount) {
                const totalQuantity = cart.reduce((sum, item) => sum + item.quantity, 0);
              
                 cartCount.textContent = totalQuantity;
            }
        });
    </script>
</body>
</html>