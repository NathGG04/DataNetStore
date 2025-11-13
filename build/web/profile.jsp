<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<!DOCTYPE html>
<html lang="vi">
    <style>
        :root {
            --border: #e5e7eb;
            --text: #111827;
            --muted: #374151;
            --bg: #ffffff;
        }

        body {
            font-family: system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial;
            background: #f9fafb;
            padding: 40px;
            color: var(--text);
        }

        .account-card {
            background: var(--bg);
            border: 1px solid var(--border);
            border-radius: 8px;
            max-width: 420px;
            margin: 0 auto;
            padding: 24px 28px;
            box-shadow: 0 1px 2px rgba(0,0,0,0.02);
        }

        .account-card h2 {
            font-size: 20px;
            font-weight: 700;
            margin: 0 0 16px 0;
        }

        dl {
            margin: 0;
        }

        .row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-top: 1px solid var(--border);
        }

        .row:first-of-type {
            border-top: none;
        }

        dt {
            font-weight: 600;
            color: var(--muted);
        }

        dd {
            margin: 0;
            color: var(--text);
        }
        .btn{
            height: 36px;
            padding: 0 14px;
            font-weight: 600;
            font-size: 14px;
            line-height: 36px;
            border-radius: 10px;
            border: 1px solid transparent;
            cursor: pointer;
            user-select: none;
            transition: transform .02s ease, background-color .15s ease, border-color .15s ease;
        }
        .btn:active{
            transform: translateY(1px);
        }
        .btn-primarys{
            background: var(--brand);
            color: #007bff;
        }
        .btn-primarys:hover{
            background: var(--brand-press);
        }
        .btn-muted{
            background: var(--btn-muted-bg);
            color: #111827;
            border-color: var(--btn-muted-border);
        }
        .actions {
            display: flex;
            gap: 10px;
            align-items: center;
            margin-top: 8px;      /* tạo khoảng cách với phần trên */
        }
    </style>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>DataNet Store</title>
        <link href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css" rel="stylesheet">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <br><br>
        <%@ include file="header.jsp" %>
        <%
            User user = (User) request.getAttribute("userInfo");
        %>
        <div class="account-card">
            <% if (user != null) {%>
            <div class="user-header">
                <h2><i class="fas fa-user-circle"></i> Thông tin cá nhân</h2>
                <p class="user-subtitle">Chi tiết tài khoản người dùng</p>
            </div>
            <dl>
                <div class="row">
                    <dt><i class="fas fa-id-card"></i> Họ và tên :</dt>
                    <dd><%= user.getFull_name()%></dd>
                </div>
                <div class="row">
                    <dt><i class="fas fa-envelope"></i> Email :</dt>
                    <dd><%= user.getEmail()%></dd>
                </div>
                <div class="row">
                    <dt><i class="fas fa-phone"></i> Số điện thoại :</dt>
                    <dd><%= user.getPhone()%></dd>
                </div>
                <div class="row">
                    <dt><i class="fas fa-map-marker-alt"></i> Địa chỉ :</dt>
                    <dd><%= user.getAddress()%></dd>
                </div>
            </dl>
            <div class="actions">
                <a href="editUser?userId=<%= user.getUser_id()%>" class="btn btn-primarys">
                    <i class="fas fa-edit"></i> Chỉnh sửa
                </a>
                <a href="home.jsp" class="btn btn-muted">
                    <i class="fas fa-arrow-left"></i> Quay lại
                </a>
            </div>
            <% } else { %>
            <div class="no-user">
                <div class="no-user-icon"><i class="fas fa-user-slash"></i></div>
                <p class="no-user-text">Không có thông tin người dùng</p>
                <div class="action-buttons">
                    <a href="login.jsp" class="btn btn-primary">
                        <i class="fas fa-sign-in-alt"></i> Đăng nhập
                    </a>
                </div>
            </div>
            <% }%>
        </div>
        <%@ include file="footer.jsp" %>
    </body>
</html>
