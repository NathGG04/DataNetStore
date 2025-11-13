<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <title>Đăng nhập</title>
    <link rel="stylesheet" href="style.css">
    <style>
        /* CSS cho form control để thay thế inline style */
        .form-group-custom input {
            width: 100%;
            padding: 10px;
            margin-top: 4px;
            border: 1px solid #ececec;
            border-radius: 6px;
            box-sizing: border-box; 
        }
        .form-group-custom label {
            font-weight: 500;
            display: block; 
            margin-bottom: 2px;
        }
        .login-container {
            width: 100%; 
            max-width: 500px; 
            background: #fff; /* Chuyển từ #fafbfc sang #fff để nổi bật */
            padding: 32px 24px; 
            border-radius: 12px; 
            box-shadow: 0 1px 12px rgba(0,0,0,0.08); 
            margin: 60px auto 0 auto;
        }
        .server-error {
            color: crimson;
            text-align: center;
            margin-bottom: 18px;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <div class="main-content" style="padding-top: 20px; padding-bottom: 80px; margin-left: 0; display: flex; justify-content: center;">
                <section  class="login-container">
                <form id="forgotForm" action="forgotpassword" method="post" style="width: 400px;">
                    <h3 style="margin-bottom: 28px; text-align: center; font-size: 26px; color: #222;">Quên mật khẩu</h3>
                    <div class="form-group-custom" style="margin-bottom: 20px;">
                        <label for="forgotEmail" class="form-label">Nhập email của bạn</label>
                        <input type="email" class="form-control" name="email" id="forgotEmail" placeholder="name@example.com" required>
                    </div>
                    <div class="form-group-custom" style="margin-bottom: 20px;">
                        <label for="forgotPhone" class="form-label">Nhập số điện thoại của bạn</label>
                        <input type="text" class="form-control" name="phone" id="forgotPhone" placeholder="Số điện thoại" required>
                    </div>
                    <% String msg = (String) request.getAttribute("message"); %>
                    <% if (msg != null) {%>
                    <div class="alert alert-info text-center" style="margin-bottom: 15px;"><%= msg%></div>
                    <% }%>
                    <button type="submit" class="premium-btn" style="width: 100%;">Gửi yêu cầu</button>
                    <p class="text-center mt-3">Quay lại <a href="login.jsp">Đăng nhập</a></p>
                </form>
            </div>
        </section>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>