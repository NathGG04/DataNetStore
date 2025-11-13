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
        <section class="login-container">
            <form action="login" method="post" id="formlogin">
                <h3 style="margin-bottom: 28px; text-align: center; font-size: 26px; color: #222;">Đăng nhập</h3>

                <%-- HIỂN THỊ LỖI SERVER (Sử dụng EL/JSTL thay vì Scriptlet) --%>
                <c:if test="${not empty error}">
                    <div class="server-error">${error}</div>
                </c:if>
                
                <%-- HIỂN THỊ THÔNG BÁO ĐĂNG KÝ THÀNH CÔNG --%>
                <c:if test="${param.success == 1}">
                    <div style="color: green; text-align: center; margin-bottom: 18px; font-weight: 600;">
                        Đăng ký thành công! Vui lòng đăng nhập.
                    </div>
                </c:if>

                <div class="form-group-custom" style="margin-bottom: 20px;">
                    <label for="email">Email</label>
                    <input type="email" name="email" id="email" 
                           value="${param.email}" required>
                </div>

                <div class="form-group-custom" style="margin-bottom: 20px;">
                    <label for="password">Mật khẩu</label>
                    <input type="password" name="password" id="password" 
                           value="${param.password}" required>
                </div>

                <button type="submit" class="premium-btn" style="width: 100%;">Đăng nhập</button>
            </form>
        </section>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>