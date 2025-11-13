/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import Model.OrderDetail;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDetailDAO {
    private final Connection conn;

    public OrderDetailDAO(Connection conn) {
        this.conn = conn;
    }

    public List<OrderDetail> getOrderDetailsByOrderId(int orderId) throws SQLException {
        List<OrderDetail> list = new ArrayList<>();
        String sql = "SELECT * FROM OrderDetail WHERE orderId=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, orderId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            OrderDetail od = new OrderDetail(
                rs.getInt("id"),
                rs.getInt("orderId"),
                rs.getInt("productId"),
                rs.getInt("quantity"),
                rs.getDouble("price")
            );
            list.add(od);
        }
        rs.close();
        ps.close();
        return list;
    }

    public boolean addOrderDetail(OrderDetail od) throws SQLException {
        String sql = "INSERT INTO OrderDetail(orderId, productId, quantity, price) VALUES (?,?,?,?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, od.getOrderId());
        ps.setInt(2, od.getProductId());
        ps.setInt(3, od.getQuantity());
        ps.setDouble(4, od.getPrice());
        int rows = ps.executeUpdate();
        ps.close();
        return rows > 0;
    }
}