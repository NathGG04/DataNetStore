<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Đăng ký tài khoản</title>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" />
    <link rel="stylesheet" href="style.css">
    <style>
        /* CSS cho thông báo lỗi */
        .error {
            color: crimson;
            font-size: 14px;
            margin-top: 4px;
            display: none; /* Mặc định ẩn, sẽ hiện khi có lỗi client-side */
        }
        /* Style cho form control */
        .form-group-custom input, .form-group-custom textarea {
            width: 100%;
            padding: 10px;
            margin-top: 4px;
            border: 1px solid #ececec;
            border-radius: 6px;
            box-sizing: border-box; 
        }
        .form-group-custom label {
            font-weight: 500;
            display: block; /* Đảm bảo label chiếm hết chiều rộng */
            margin-bottom: 2px;
        }
        .register-container {
            width: 100%; 
            max-width: 500px; 
            background: #fff;
            padding: 32px 24px; 
            border-radius: 12px; 
            box-shadow: 0 1px 12px rgba(0,0,0,0.08); 
            margin: 60px auto 0 auto;
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>
    
    <div class="main-content" style="padding-top: 20px; padding-bottom: 80px; margin-left: 0; display: flex; justify-content: center;">
        <section class="register-container">
            <form action="register" method="post" id="formregister">
                <h3 style="margin-bottom: 28px; text-align: center; font-size: 26px; color: #222;">Đăng ký tài khoản</h3>

                <%-- HIỂN THỊ LỖI TỪ SERVLET (${error}) --%>
                <c:if test="${not empty error}">
                  <div class="server-error" style="color: crimson; text-align: center; margin-bottom: 18px; font-weight: 600;">${error}</div>
                </c:if>

                <div class="form-group-custom" style="margin-bottom: 20px;">
                    <label for="username">Họ và Tên</label>
                    <%-- Dùng ${param.username} để giữ giá trị cũ --%>
                    <input type="text" name="username" id="username" value="${param.username}" required>
                    <div class="error" id="nameerror">Tên không được để trống</div>
                </div>

                <div class="form-group-custom" style="margin-bottom: 20px;">
                    <label for="email">Email</label>
                    <%-- Dùng ${param.email} để giữ giá trị cũ --%>
                    <input type="email" name="email" id="email" value="${param.email}" required>
                    <div class="error" id="emailerror">Email sai định dạng.</div>
                </div>

                <div class="form-group-custom" style="margin-bottom: 20px;">
                    <label for="phone">Số điện thoại</label>
                    <%-- Dùng ${param.phone} để giữ giá trị cũ --%>
                    <input type="text" name="phone" id="phone" value="${param.phone}" required>
                    <div class="error" id="phoneerror">Số điện thoại cần 10 chữ số.</div>
                </div>

                <div class="form-group-custom" style="margin-bottom: 20px;">
                    <label for="password">Mật khẩu</label>
                    <input type="password" name="password" id="password" required>
                    <div class="error" id="passworderror">Mật khẩu cần chữ hoa, ký tự đặc biệt, tối đa 6 ký tự.</div>
                </div>

                <div class="form-group-custom" style="margin-bottom: 20px;">
                    <label for="repassword">Nhập lại mật khẩu</label>
                    <input type="password" id="repassword" required>
                    <div class="error" id="repassworderror">Mật khẩu nhập lại không khớp.</div>
                </div>
                
                <div class="form-group-custom" style="margin-bottom: 20px;">
                    <label for="address">Địa chỉ</label>
                    <%-- Dùng ${param.address} để giữ giá trị cũ --%>
                    <textarea name="address" id="address">${param.address}</textarea>
                </div>

                <div class="error text-center" id="duplicateerror" style="text-align: center; margin-bottom: 15px;">Thông tin đăng ký đã tồn tại!</div>

                <button type="submit" class="premium-btn" style="width: 100%;">Đăng ký</button>
            </form>
        </section>
    </div>
    
    <%@ include file="footer.jsp" %>

    <script>
    /* -------------------------------------- */
    /* LOGIC KIỂM TRA LỖI PHÍA CLIENT */
    /* -------------------------------------- */
    const form = document.getElementById('formregister');
    const username = document.getElementById('username');
    const email = document.getElementById('email');
    const phone = document.getElementById('phone');
    const password = document.getElementById('password');
    const repassword = document.getElementById('repassword');
    const address = document.getElementById('address');

    const nameerror = document.getElementById('nameerror');
    const emailerror = document.getElementById('emailerror');
    const phoneerror = document.getElementById('phoneerror');
    const passworderror = document.getElementById('passworderror');
    const repassworderror = document.getElementById('repassworderror');
    const duplicateerror = document.getElementById('duplicateerror');
    
    function validateEmail(email) {
      const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      return re.test(email);
    }

    function validatePhone(phone) {
      const re = /^[0-9]{10}$/;
      return re.test(phone);
    }

    function validatePassword(password) {
      const hasUppercase = /[A-Z]/.test(password);
      const hasSpecial = /[^A-Za-z0-9]/.test(password);
      return hasUppercase && hasSpecial && password.length <= 6; 
    }

    form.addEventListener('submit', function(e) {
      // 1. NGĂN CHẶN SUBMIT MẶC ĐỊNH
      e.preventDefault(); 
      let isValid = true;

      // 2. Reset lỗi
      nameerror.style.display = emailerror.style.display = phoneerror.style.display =
      passworderror.style.display = repassworderror.style.display = duplicateerror.style.display = 'none';

      // 3. Kiểm tra lỗi (Validation)
      if (!username.value.trim()) {
        nameerror.style.display = 'block';
        isValid = false;
      }

      if (!validateEmail(email.value)) {
        emailerror.textContent = "Email sai định dạng.";
        emailerror.style.display = 'block';
        isValid = false;
      }

      if (!validatePhone(phone.value)) {
        phoneerror.textContent = "Số điện thoại cần 10 chữ số.";
        phoneerror.style.display = 'block';
        isValid = false;
      }

      if (!validatePassword(password.value)) {
        passworderror.style.display = 'block';
        isValid = false;
      }

      if (repassword.value !== password.value || repassword.value === "") {
        repassworderror.style.display = 'block';
        isValid = false;
      }
      
      // (Bỏ qua kiểm tra trùng lặp client-side bằng localStorage
      // vì server-side đã đảm nhận việc kiểm tra trùng lặp DB tốt hơn)

      // 4. Nếu validation client thành công, submit form đến Servlet
      if (isValid) {
        form.submit();
      }
    });
    </script>
</body>
</html>