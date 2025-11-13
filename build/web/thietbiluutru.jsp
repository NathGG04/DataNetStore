<%-- 
    Document   : thietbimang
    Created on : Nov 13, 2025, 5:19:24 AM
    Author     : nathv
--%>

<%@page import="DAO.BrandDao"%>
<%@page import="DAO.ProductImageDao"%>
<%@page import="DAO.ProductDao"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="Model.Brands"%>
<%@page import="Model.ProductImage"%>
<%@page import="Model.Product"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String cat = request.getParameter("cat");
    String brandIdParam = request.getParameter("brandId");
    Integer selectedBrandId = null;
    if (brandIdParam != null && !brandIdParam.trim().isEmpty()) {
        try {
            selectedBrandId = Integer.valueOf(brandIdParam.trim());
        } catch (NumberFormatException ignored) {
            selectedBrandId = null;
        }
    }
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
    Map<String, Integer> brandIdByKey = new HashMap<>();
    Map<Integer, String> brandKeyById = new HashMap<>();
    try {
        BrandDao brandDao = new BrandDao();
        List<Brands> brands = brandDao.getAllBrands();
        for (Brands brand : brands) {
            if (brand.getBrandName() != null) {
                String normalizedKey = brand.getBrandName().toLowerCase().replaceAll("[^a-z0-9]", "");
                brandIdByKey.put(normalizedKey, brand.getBrandId());
                brandKeyById.put(brand.getBrandId(), normalizedKey);
            }
        }
    } catch (Exception ex) {
        ex.printStackTrace();
    }
    String selectedBrandKey = null;
    if (selectedBrandId != null) {
        selectedBrandKey = brandKeyById.get(selectedBrandId);
    }
    Integer synologyBrandId = brandIdByKey.get("synology");
    String synologyBrandKey = null;
    if (synologyBrandId != null) {
        synologyBrandKey = brandKeyById.get(synologyBrandId);
    }
    if (synologyBrandKey == null) {
        synologyBrandKey = "synology";
    }
    Integer wdBrandId = null;
    String wdBrandKey = null;
    if (brandIdByKey.containsKey("wdgreen")) {
        wdBrandId = brandIdByKey.get("wdgreen");
        wdBrandKey = "wdgreen";
    } else if (brandIdByKey.containsKey("westerndigital")) {
        wdBrandId = brandIdByKey.get("westerndigital");
        wdBrandKey = "westerndigital";
    } else if (brandIdByKey.containsKey("wd")) {
        wdBrandId = brandIdByKey.get("wd");
        wdBrandKey = "wd";
    }
    if (wdBrandKey == null) {
        wdBrandKey = "wdgreen";
    }
    Integer kingstonBrandId = null;
    String kingstonBrandKey = null;
    if (brandIdByKey.containsKey("kingston")) {
        kingstonBrandId = brandIdByKey.get("kingston");
        kingstonBrandKey = "kingston";
    } else if (brandIdByKey.containsKey("kingstone")) {
        kingstonBrandId = brandIdByKey.get("kingstone");
        kingstonBrandKey = "kingstone";
    }
    if (kingstonBrandKey == null) {
        kingstonBrandKey = "kingston";
    }
    Integer toshibaBrandId = brandIdByKey.get("toshiba");
    String toshibaBrandKeyValue = null;
    if (toshibaBrandId != null) {
        toshibaBrandKeyValue = brandKeyById.get(toshibaBrandId);
    }
    if (toshibaBrandKeyValue == null) {
        toshibaBrandKeyValue = "toshiba";
    }
    boolean isSynologySelected = (synologyBrandKey != null && synologyBrandKey.equals(selectedBrandKey)) || (selectedBrandId != null && synologyBrandId != null && selectedBrandId.equals(synologyBrandId));
    boolean isWdSelected = (wdBrandKey != null && wdBrandKey.equals(selectedBrandKey)) || (selectedBrandId != null && wdBrandId != null && selectedBrandId.equals(wdBrandId));
    boolean isKingstonSelected = (kingstonBrandKey != null && kingstonBrandKey.equals(selectedBrandKey)) || (selectedBrandId != null && kingstonBrandId != null && selectedBrandId.equals(kingstonBrandId));
    boolean isToshibaSelected = (toshibaBrandKeyValue != null && toshibaBrandKeyValue.equals(selectedBrandKey)) || (selectedBrandId != null && toshibaBrandId != null && selectedBrandId.equals(toshibaBrandId));
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>DataNet Store</title>
        <link href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css" rel="stylesheet">
        <link rel="stylesheet" href="style.css">
        <style>
            .brand-filter-group {
                display: flex;
                flex-direction: column;
                gap: 12px;
            }

            .brand-filter-trigger {
                border: 1px solid transparent;
                border-radius: 12px;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 8px;
                transition: border-color 0.2s ease, box-shadow 0.2s ease;
            }

            .brand-filter-trigger img {
                max-width: 100%;
                height: auto;
                display: block;
            }

            .brand-filter-trigger:hover {
                border-color: #888;
                box-shadow: 0 0 0 3px rgba(0, 0, 0, 0.05);
            }

            .brand-filter-trigger.active {
                border-color: #000;
                box-shadow: 0 0 0 3px rgba(0, 0, 0, 0.1);
            }

            .brand-filter-trigger[data-brand-id="all"] {
                font-weight: 600;
                font-size: 16px;
                text-transform: uppercase;
                background-color: #f5f5f5;
            }
        </style>
    </head>
    <body>
        <%@ include file="header.jsp" %>
        <main class="main-content">
            <div class="content-flex">
                 <div class="left-col">
                    <div class="category-explorer" style="border-color:#000; width: 100%; padding: 16px;">
                        <div class="brand-filter-group">
                            <div class="brand-filter-trigger <%= (selectedBrandId == null ? "active" : "") %>" data-brand-id="all">
                                Tất cả
                            </div>
                            <div class="brand-filter-trigger <%= (isSynologySelected ? "active" : "") %>"
                                 data-brand-id="<%= synologyBrandId != null ? synologyBrandId : "" %>"
                                 data-brand-key="<%= synologyBrandKey %>">
                                <img src="image/synology.png"
                                     alt="Synology"
                                     style="width: 100%; height: auto;">
                            </div>
                            <div class="brand-filter-trigger <%= (isWdSelected ? "active" : "") %>"
                                 data-brand-id="<%= wdBrandId != null ? wdBrandId : "" %>"
                                 data-brand-key="<%= wdBrandKey != null ? wdBrandKey : "wdgreen" %>">
                                <img src="image/wdgreen.png"
                                     alt="WD Green"
                                     style="width: 100%; height: auto;">
                            </div>
                            <div class="brand-filter-trigger <%= (isKingstonSelected ? "active" : "") %>"
                                 data-brand-id="<%= kingstonBrandId != null ? kingstonBrandId : "" %>"
                                 data-brand-key="<%= kingstonBrandKey != null ? kingstonBrandKey : "kingston" %>">
                                <img src="image/kingstone.png"
                                     alt="Kingston"
                                     style="width: 100%; height: auto;">
                            </div>
                            <div class="brand-filter-trigger <%= (isToshibaSelected ? "active" : "") %>"
                                 data-brand-id="<%= toshibaBrandId != null ? toshibaBrandId : "" %>"
                                 data-brand-key="<%= toshibaBrandKeyValue %>">
                                <img src="image/Toshiba.png"
                                     alt="Toshiba"
                                     style="width: 100%; height: auto;">
                            </div>
                        </div>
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
                                String productBrandKey = brandKeyById.get(p.getBrandId());
                                if (productBrandKey == null) {
                                    productBrandKey = String.valueOf(p.getBrandId());
                                }
                %>
                <div class="cartegory-right-content-item" data-brand-id="<%= p.getBrandId() %>" data-brand-key="<%= productBrandKey %>">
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

                const brandFilterTriggers = document.querySelectorAll('.brand-filter-trigger');
                const productItems = document.querySelectorAll('.cartegory-right-content-item');
                const initialBrandId = '<%= selectedBrandId != null ? selectedBrandId : "" %>';
                const initialBrandKey = '<%= selectedBrandKey != null ? selectedBrandKey : "" %>';

                function setActiveTrigger(targetBrandId, targetBrandKey) {
                    brandFilterTriggers.forEach(function (trigger) {
                        const triggerBrandId = trigger.getAttribute('data-brand-id');
                        const triggerBrandKey = trigger.getAttribute('data-brand-key');
                        const isAllTrigger = triggerBrandId === 'all';
                        let isActive = false;

                        if (!targetBrandId && !targetBrandKey) {
                            isActive = isAllTrigger;
                        } else if (targetBrandId && triggerBrandId === targetBrandId) {
                            isActive = true;
                        } else if (!targetBrandId && targetBrandKey && triggerBrandKey === targetBrandKey) {
                            isActive = true;
                        } else if (targetBrandId && targetBrandKey && (triggerBrandId === targetBrandId || triggerBrandKey === targetBrandKey)) {
                            isActive = true;
                        }

                        trigger.classList.toggle('active', isActive);
                    });
                }

                function applyBrandFilter(brandId, brandKey) {
                    const normalizedBrandId = brandId && brandId !== 'null' && brandId !== '' && brandId !== 'all' ? brandId : null;
                    const normalizedBrandKey = brandKey && brandKey !== 'null' && brandKey !== '' ? brandKey : null;

                    productItems.forEach(function (item) {
                        const itemBrandId = item.getAttribute('data-brand-id');
                        const itemBrandKey = item.getAttribute('data-brand-key');
                        const matchesById = normalizedBrandId ? itemBrandId === normalizedBrandId : false;
                        const matchesByKey = normalizedBrandKey ? itemBrandKey === normalizedBrandKey : false;

                        if (!normalizedBrandId && !normalizedBrandKey) {
                            item.style.display = '';
                        } else if (matchesById || (!normalizedBrandId && matchesByKey)) {
                            item.style.display = '';
                        } else {
                            item.style.display = 'none';
                        }
                    });

                    setActiveTrigger(normalizedBrandId, normalizedBrandKey);
                }

                brandFilterTriggers.forEach(function (trigger) {
                    trigger.addEventListener('click', function () {
                        const brandId = trigger.getAttribute('data-brand-id');
                        const brandKey = trigger.getAttribute('data-brand-key');

                        if (brandId === 'all') {
                            applyBrandFilter(null, null);
                        } else {
                            applyBrandFilter(brandId, brandKey);
                        }
                    });
                });

                applyBrandFilter(initialBrandId, initialBrandKey);
            });
        </script>
    </body>
</html>