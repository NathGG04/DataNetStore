<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>404 Not Found</title>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.1.0/fonts/remixicon.css" rel="stylesheet">
    <style>
        body {
            background: #f5f5f7;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
            font-family: Arial, sans-serif;
        }
        .notfound-container {
            text-align: center;
            background: #fff;
            border-radius: 18px;
            box-shadow: 0 2px 16px rgba(0,0,0,0.06);
            padding: 48px 36px;
            max-width: 420px;
        }
        .notfound-icon {
            font-size: 56px;
            color: #ff9f43;
            margin-bottom: 14px;
        }
        .notfound-title {
            font-size: 42px;
            font-weight: 800;
            color: #222;
        }
        .notfound-desc {
            color: #888;
            font-size: 17px;
            margin: 16px 0 28px 0;
        }
        .notfound-btn {
            display: inline-block;
            padding: 10px 28px;
            background: #1a73e8;
            color: #fff;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            transition: background 0.18s;
        }
        .notfound-btn:hover {
            background: #0b57cf;
        }
    </style>
</head>
<body>
    <div class="notfound-container">
        <div class="notfound-icon">
            <i class="ri-error-warning-line"></i>
        </div>
        <div class="notfound-title">404</div>
        <div class="notfound-desc">Trang bạn tìm kiếm không tồn tại!<br>Vui lòng kiểm tra lại đường dẫn hoặc quay về trang chủ.</div>
        <a class="notfound-btn" href="home.jsp">Quay về trang chủ</a>
    </div>
</body>
</html>