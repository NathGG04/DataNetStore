<%@page import="Model.Order"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>
<%@ page import="DAO.OrderDao" %>

<%
    if (session.getAttribute("userRole") == null || !session.getAttribute("userRole").equals("admin")) {
        response.sendRedirect("NotFound404.jsp");
        return;
    }

    int totalOrders = 0;
    try {
        OrderDao dao = new OrderDao();
        totalOrders = dao.countAllOrders();
    } catch (Exception e) {
        totalOrders = 0;
    }

    OrderDao orderDao = new OrderDao();
    List<Order> orders = orderDao.getAllOrders();
    int totalInvoices = orders.size();
    int paidInvoices = 0;
    int unpaidInvoices = 0;
    double totalAmount = 0;
    for (Order o : orders) {
        if ("paid".equalsIgnoreCase(o.getPaymentStatus())) {
            paidInvoices++;
        } else {
            unpaidInvoices++;
        }
        totalAmount += o.getTotalAmount();
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Quản lý hóa đơn</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <style>
            body {
                margin: 0;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .sidebar {
                height: 100vh;
                background-color: #23272b;
                color: #fff;
                padding: 20px;
            }
            .sidebar a {
                display: block;
                color: #fff;
                margin: 10px 0;
                text-decoration: none;
                transition: all 0.2s ease-in-out;
            }
            .sidebar a:hover {
                text-decoration: underline;
                margin-left: 5px;
            }
            .sidebar .collapse a {
                font-size: 14px;
                margin-left: 15px;
            }

            h1 {
                text-align: center;
                font-weight: 700;
                color: #23272b;
                margin-bottom: 30px;
            }

            .stat-box {
                margin-bottom: 25px;
                padding: 15px 20px;
                background: #f9fafc;
                border-radius: 10px;
                box-shadow: inset 0 0 5px rgba(0,0,0,0.05);
                font-size: 15px;
            }

            .stat-box span {
                margin-right: 24px;
                font-weight: 600;
            }

            .invoice-table {
                width: 100%;
                border-collapse: collapse;
                border-radius: 10px;
                overflow: hidden;
                background: #fff;
            }

            .invoice-table th, .invoice-table td {
                border: 1px solid #ddd;
                padding: 10px;
                text-align: center;
                vertical-align: middle;
                font-size: 14px;
            }

            .invoice-table th {
                background-color: #f2f2f2;
                font-weight: 600;
            }

            .invoice-table tr:hover {
                background-color: #f8f9fa;
            }

            .invoice-table a {
                color: #23272b;
                font-weight: bold;
                text-decoration: none;
            }

            .invoice-table a:hover {
                color: #0d6efd;
                text-decoration: underline;
            }
        </style>
    </head>

    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar -->
                <div class="col-md-2 sidebar">
                    <div class="email-info mb-3"><i class="fa-regular fa-user"></i> Email: ${sessionScope.userEmail}</div>
                    <ul class="list-unstyled">
                        <li><a href="home.jsp"><i class="fa-solid fa-cash-register"></i> Bán hàng</a></li>

                        <li>
                            <a data-bs-toggle="collapse" href="#staffMenu" role="button">
                                <i class="fa-solid fa-users"></i> Quản lý nhân viên <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="staffMenu">
                                <a href="addstaff.jsp">Thêm nhân viên</a>
                                <a href="viewstaff">Xem thông tin nhân viên</a>
                            </div>
                        </li>

                        <li><a href="informationuser.jsp"><i class="fa-solid fa-user-group"></i> Quản lý khách hàng</a></li>

                        <li>
                            <a data-bs-toggle="collapse" href="#productMenu" role="button">
                                <i class="fa-solid fa-boxes-stacked"></i> Quản lý sản phẩm <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="productMenu">
                                <a href="addcategory.jsp">Thêm danh mục</a>
                                <a href="addsupplier.jsp">Thêm nhà cung cấp</a>
                                <a href="viewProduct">Danh sách sản phẩm</a>
                            </div>
                        </li>

                        <li>
                            <a data-bs-toggle="collapse" href="#supplierMenu" role="button">
                                <i class="fa-solid fa-truck"></i> Nhà cung cấp <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="supplierMenu">
                                <a href="addsupplier.jsp">Thêm nhà cung cấp</a>
                                <a href="viewsupplier">Xem nhà cung cấp</a>
                            </div>
                        </li>

                        <li>
                            <a data-bs-toggle="collapse" href="#inventoryMenu" role="button">
                                <i class="fa-solid fa-warehouse"></i> Kho hàng <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="inventoryMenu">
                                <a href="viewinventory">Xem sản phẩm trong kho</a>
                                <a href="addinventory">Nhập kho</a>
                            </div>
                        </li>

                        <li>
                            <a data-bs-toggle="collapse" href="#orderMenu" role="button">
                                <i class="fa-solid fa-file-invoice"></i> Quản lý đơn hàng (<%= totalOrders%>) <i class="fa-solid fa-chevron-down float-end"></i>
                            </a>
                            <div class="collapse" id="orderMenu">
                                <a href="/DataNetStore/orders">📋 Danh sách đơn hàng</a>
                                <a href="/DataNetStore/orders?status=delivered">✅ Đơn hàng đã giao</a>
                                <a href="/DataNetStore/orders?status=return">↩️ Trả hàng</a>
                            </div>
                        </li>

                        <li><a href="invoiceList.jsp"><i class="fa-solid fa-receipt"></i> Quản lý hóa đơn</a></li>
                        <li><a href="report.jsp"><i class="fa-solid fa-chart-pie"></i> Báo cáo doanh thu</a></li>
                        <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a></li>
                    </ul>
                </div>

                <!-- Main content -->
                <div class="col-md-10 main-content">
                    <h1>QUẢN LÝ HÓA ĐƠN</h1>

                    <div class="stat-box">
                        <span>Tổng số hóa đơn: <%= totalInvoices%></span>
                        <span>Đã thanh toán: <%= paidInvoices%></span>
                        <span>Chưa thanh toán: <%= unpaidInvoices%></span>
                        <span>Tổng tiền: <%= String.format("%,.0f", totalAmount)%>₫</span>
                    </div>

                    <table class="invoice-table">
                        <tr>
                            <th>Mã hóa đơn</th>
                            <th>ID Khách hàng</th>
                            <th>Ngày đặt</th>
                            <th>Trạng thái</th>
                            <th>Thanh toán</th>
                            <th>Tổng tiền</th>
                            <th>Xem chi tiết</th>
                        </tr>
                        <% for (Order o : orders) {%>
                        <tr>
                            <td><%= o.getOrderId()%></td>
                            <td><%= o.getCustomerId()%></td>
                            <td><%= o.getOrderDate()%></td>
                            <td>
                                <select class="status-select" data-order-id="<%= o.getOrderId() %>">
                                    <option value="pending" <%= o.getStatus().equals("pending") ? "selected" : "" %>>pending</option>
                                    <option value="confirmed" <%= o.getStatus().equals("confirmed") ? "selected" : "" %>>confirmed</option>
                                    <option value="processing" <%= o.getStatus().equals("processing") ? "selected" : "" %>>processing</option>
                                    <option value="shipping" <%= o.getStatus().equals("shipping") ? "selected" : "" %>>shipping</option>
                                    <option value="delivered" <%= o.getStatus().equals("delivered") ? "selected" : "" %>>delivered</option>
                                    <option value="cancelled" <%= o.getStatus().equals("cancelled") ? "selected" : "" %>>cancelled</option>
                                    <option value="returned" <%= o.getStatus().equals("returned") ? "selected" : "" %>>returned</option>
                                </select>
                            </td>

                            <td><%= o.getPaymentStatus() %></td>
                            <td><%= String.format("%,.0f", o.getTotalAmount()) %>₫</td>
                            <td><a href="hoadon.jsp?order_id=<%=o.getOrderId()%>" target="_blank">Xem</a></td>
                        </tr>
                        <% } %>
                    </table>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        )

        <script>
document.querySelectorAll('.status-select').forEach(select => {
  select.addEventListener('change', async function() {
    const orderId = this.dataset.orderId;
    const newStatus = this.value;
    console.log("DEBUG: orderId lấy được: ", orderId); 
    console.log("DEBUG: newStatus lấy được: ", newStatus);

    // >>> SỬA LỖI: KIỂM TRA ĐỂ TRÁNH GỬI orderId RỖNG <<<
    // Đảm bảo orderId là một số hợp lệ. Nếu không, báo lỗi và dừng.
    if (!orderId || isNaN(parseInt(orderId))) {
        alert('⚠️ Lỗi: Không thể xác định Mã đơn hàng (orderId không hợp lệ).');
        console.error('Lỗi JS: orderId không hợp lệ hoặc bị thiếu:', orderId);
        return; 
    }
    // >>> HẾT SỬA LỖI <<<

    const confirmChange = confirm(`Xác nhận đổi trạng thái đơn #${orderId} sang "${newStatus}"?`);
    if (!confirmChange) return;

    try {
      const response = await fetch('UpdateOrderStatusServlet', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: `orderId=${orderId}&status=${newStatus}` // [cite: 60]
      });
      const result = await response.json(); // [cite: 61]
      if (result.success) {
        alert('✅ Cập nhật trạng thái thành công!'); // [cite: 62]
      } else {
        alert('❌ Cập nhật thất bại! Lỗi: ' + (result.error || 'Không rõ nguyên nhân')); // Thêm thông báo lỗi từ server [cite: 63]
      }
    } catch (error) {
      alert('⚠️ Lỗi kết nối server!'); // [cite: 64]
      console.error(error); // [cite: 64]
    }
  });
});
</script>

    </body>
</html>
