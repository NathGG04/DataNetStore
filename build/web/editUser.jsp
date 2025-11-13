<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%
    User userToEdit = (User) request.getAttribute("userToEdit");
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chỉnh sửa thông tin</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css" />
    <style>
        .edit-form-container {
            max-width: 850px;
            margin: 100px auto;
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 40px;
            font-family: 'Segoe UI', sans-serif;
        }

        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .form-title {
            font-size: 26px;
            color: #333;
            font-weight: bold;
        }

        .form-subtitle {
            color: #777;
            font-size: 15px;
        }

        .alert {
            border-radius: 10px;
            padding: 12px 16px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 15px;
        }

        .alert i {
            font-size: 18px;
        }

        .alert-error {
            background-color: #ffe5e5;
            color: #d93025;
            border-left: 4px solid #d93025;
        }

        .alert-success {
            background-color: #e6f4ea;
            color: #188038;
            border-left: 4px solid #188038;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-row {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .form-label {
            font-weight: 600;
            display: block;
            margin-bottom: 6px;
            color: #333;
        }

        .required {
            color: #d93025;
        }

        .form-input-container {
            position: relative;
        }

        .input-icon {
            position: absolute;
            top: 50%;
            left: 12px;
            transform: translateY(-50%);
            color: #888;
        }

        .form-input {
            width: 100%;
            padding: 10px 12px 10px 38px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            transition: border-color 0.3s ease;
        }

        .form-input:focus {
            border-color: #0DB7EA;
            outline: none;
        }

        .password-toggle {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: none;
            cursor: pointer;
            color: #777;
        }

        .form-actions {
            text-align: center;
            margin-top: 30px;
        }

        .btn {
            display: inline-block;
            padding: 10px 22px;
            border-radius: 25px;
            font-size: 15px;
            font-weight: 600;
            text-decoration: none;
            margin: 0 10px;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }

        .btn-primary {
            background-color: #0DB7EA;
            color: white;
        }

        .btn-primary:hover {
            background-color: #099ac6;
        }

        .btn-secondary {
            background-color: #ddd;
            color: #333;
        }

        .btn-secondary:hover {
            background-color: #ccc;
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>

    <div class="edit-form-container">
        <div class="form-header">
            <h2 class="form-title">Chỉnh sửa thông tin</h2>
            <p class="form-subtitle">Cập nhật thông tin cá nhân của bạn</p>
        </div>

        <% if (error != null) { %>
        <div class="alert alert-error">
            <i class="fas fa-exclamation-triangle"></i> <%= error %>
        </div>
        <% } %>

        <% if (success != null) { %>
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> <%= success %>
        </div>
        <% } %>

        <% if (userToEdit != null) { %>
        <form action="editUser" method="post" id="editUserForm">
            <input type="hidden" name="userId" value="<%= userToEdit.getUser_id() %>">

            <div class="form-group">
                <label class="form-label" for="fullName">Họ và tên <span class="required">*</span></label>
                <div class="form-input-container">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" id="fullName" name="fullName" class="form-input"
                           value="<%= userToEdit.getFull_name() != null ? userToEdit.getFull_name() : "" %>"
                           placeholder="Nhập họ và tên" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="form-label" for="username">Tên đăng nhập <span class="required">*</span></label>
                    <div class="form-input-container">
                        <i class="fas fa-user-circle input-icon"></i>
                        <input type="text" id="username" name="username" class="form-input"
                               value="<%= userToEdit.getUsername() != null ? userToEdit.getUsername() : "" %>"
                               placeholder="Tên đăng nhập" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Email</label>
                    <div style="padding: 10px 12px; background: #f8f8f8; border-radius: 8px; border: 1px solid #ddd;">
                        <%= userToEdit.getEmail() %>
                    </div>
                    <input type="hidden" name="email" id="email" value="<%= userToEdit.getEmail() %>">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="form-label" for="phone">Số điện thoại <span class="required">*</span></label>
                    <div class="form-input-container">
                        <i class="fas fa-phone input-icon"></i>
                        <input type="tel" id="phone" name="phone" class="form-input"
                               value="<%= userToEdit.getPhone() != null ? userToEdit.getPhone() : "" %>"
                               placeholder="0123456789" required>
                    </div>
                </div>

                <div class="form-group password-group">
                    <label class="form-label" for="password">Mật khẩu mới</label>
                    <div class="form-input-container">
                        <i class="fas fa-lock input-icon"></i>
                        <input type="password" id="password" name="password" class="form-input"
                               placeholder="Để trống nếu không đổi">
                        <button type="button" class="password-toggle" onclick="togglePassword()">
                            <i class="fas fa-eye" id="passwordIcon"></i>
                        </button>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label class="form-label" for="address">Địa chỉ</label>
                <div class="form-input-container">
                    <i class="fas fa-map-marker-alt input-icon"></i>
                    <input type="text" id="address" name="address" class="form-input"
                           value="<%= userToEdit.getAddress() != null ? userToEdit.getAddress() : "" %>"
                           placeholder="Nhập địa chỉ">
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save"></i> Lưu thay đổi
                </button>
                <a href="userInfo.jsp" class="btn btn-secondary">
                    <i class="fas fa-times"></i> Hủy bỏ
                </a>
            </div>
        </form>
        <% } else { %>
        <div class="alert alert-error">
            <i class="fas fa-exclamation-triangle"></i> Không tìm thấy thông tin người dùng để chỉnh sửa.
        </div>
        <div class="form-actions">
            <a href="userInfo.jsp" class="btn btn-primary">
                <i class="fas fa-arrow-left"></i> Quay lại
            </a>
        </div>
        <% } %>
    </div>

     <script>
            function togglePassword() {
                const passwordInput = document.getElementById('password');
                const passwordIcon = document.getElementById('passwordIcon');

                if (passwordInput.type === 'password') {
                    passwordInput.type = 'text';
                    passwordIcon.classList.remove('fa-eye');
                    passwordIcon.classList.add('fa-eye-slash');
                } else {
                    passwordInput.type = 'password';
                    passwordIcon.classList.remove('fa-eye-slash');
                    passwordIcon.classList.add('fa-eye');
                }
            }

            // Form validation
            document.getElementById('editUserForm').addEventListener('submit', function (e) {
                const phone = document.getElementById('phone').value;
                const email = document.getElementById('email').value;

                // Validate phone number
                const phoneRegex = /^(\+84|0)[3-9]\d{8}$/;
                if (!phoneRegex.test(phone)) {
                    alert('Số điện thoại không hợp lệ. Vui lòng nhập số điện thoại Việt Nam.');
                    e.preventDefault();
                    return;
                }

                // Validate email
                const emailRegex = /^[A-Za-z0-9+_.-]+@(.+)$/;
                if (!emailRegex.test(email)) {
                    alert('Định dạng email không hợp lệ.');
                    e.preventDefault();
                    return;
                }
            });
        </script>
    </body>
</html>