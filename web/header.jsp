<%-- 
    Document   : header
    Created on : Oct 29, 2025, 7:38:03 AM
    Author     : nathv
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>DataNet Store</title>
        <link href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <header class="header">
            <div class="left-section">
                <i class="ri-menu-line menu-btn" id="menuBtn"></i>
                <a href="home.jsp">
                <img src="image/logo.png" alt="Logo" class="logo">
                </a>
            </div>
            <nav class="nav-links">
                <form action="search.jsp" method="get">
                <div class="search-bar">
                    <span class="search-icon"><i class="ri-search-line search-icon"></i></span>
                    <input type="text" name="query" placeholder="Tìm kiếm">
                    <button type="submit">Tìm kiếm</button>
                </div>
                </form>
            </nav>
            <div class="nav-right">
                <c:if test="${not empty sessionScope.userFullName}">
                    <%-- ĐÃ ĐĂNG NHẬP --%>
                    <div class="user-menu-wrapper">
                        <div class="icon settings" id="settingsIcon">
                            <i class="ri-user-line"></i> ${sessionScope.userFullName}
                        </div>

                        <div class="settings-dropdown" id="settingsDropdown">
                            <ul>
                                <li onclick="window.location.href = 'UserInfoByEmailServlet'"><i class="ri-user-line"></i> Thông tin cá nhân</li>
                                <li onclick="window.location.href = '<%=request.getContextPath()%>/logout'"><i class="ri-logout-box-line"></i>Đăng xuất</li>
                            </ul>
                        </div>

                    </div>
                </c:if>

                <c:if test="${empty sessionScope.userFullName}">
                    <%-- CHƯA ĐĂNG NHẬP --%>
                    <span class="nav-link" onclick="window.location.href='register.jsp'">Đăng ký</span> |
                    <span class="nav-link" onclick="window.location.href='login.jsp'">Đăng nhập</span>
                </c:if>
            </div>
        </header>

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
        <script>
            // Script mở/đóng sidebar
            const menuBtn = document.getElementById('menuBtn');
            const sidebar = document.getElementById('sidebar');

            menuBtn.addEventListener('click', () => {
                sidebar.classList.toggle('closed');
            });
        </script>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const settingsIcon = document.getElementById('settingsIcon');
                const dropdown = document.getElementById('settingsDropdown');

                if (settingsIcon && dropdown) {
                    settingsIcon.addEventListener('click', function (e) {
                        e.stopPropagation();
                        dropdown.classList.toggle('open');
                    });

                    document.addEventListener('click', function (e) {
                        if (!settingsIcon.contains(e.target) && !dropdown.contains(e.target)) {
                            dropdown.classList.remove('open');
                        }
                    });
                }
            });
        </script>
        <script>
            // Script cho việc hiển thị section trong ADMIN.jsp
            function showSection(id) {
                document.querySelectorAll('.content-section').forEach(sec => sec.style.display = 'none');
                document.getElementById(id).style.display = 'block';
            }
        </script>
      
<script>
  function search() {
    const q = document.getElementById('searchInput').value.trim();
    if (q) {
      window.location.href = 'search.jsp?query=' + encodeURIComponent(q);
    }
  }

  // Cho phép nhấn Enter để tìm
  document.getElementById('searchInput').addEventListener('keypress', function(e) {
    if (e.key === 'Enter') search();
  });
</script>

<style>
.user-menu {
    position: relative;
    display: inline-block;
    cursor: pointer;
}

.user-name {
    display: flex;
    align-items: center;
    gap: 4px;
    font-weight: 500;
    color: #333;
}

.settings-dropdown {
    display: none;
    position: absolute;
    right: 0;
    top: 120%;
    background: #fff;
    border: 1px solid #ddd;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.15);
    z-index: 999;
    min-width: 180px;
}

.settings-dropdown.open {
    display: block;
}

.settings-dropdown ul {
    list-style: none;
    padding: 8px 0;
    margin: 0;
}

.settings-dropdown li {
    padding: 10px 16px;
    display: flex;
    align-items: center;
    gap: 8px;
    color: #333;
    transition: background 0.3s;
}

.settings-dropdown li:hover {
    background-color: #f3f3f3;
}
.nav-link {
    cursor: pointer;
    color: #333;
    text-decoration: none;
    font-weight: 500;
    margin: 0 8px;
}

.nav-link:hover {
    text-decoration: underline;
}
</style>


    </body>
</html>