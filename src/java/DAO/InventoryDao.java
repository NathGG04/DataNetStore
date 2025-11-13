package DAO;
import Controller.Connect;
import java.sql.*;
import java.util.*;
import Model.InventoryItem;

public class InventoryDao {
    private Connection conn;
    public InventoryDao() throws Exception {
        conn = Connect.kn();
    }
    public List<InventoryItem> getAllInventoryItems() throws SQLException {
        List<InventoryItem> list = new ArrayList<>();
        String sql = "SELECT i.product_id, p.product_name, i.quantity_change, i.created_at FROM inventory_transactions i JOIN products p ON i.product_id = p.product_id ORDER BY i.created_at DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            InventoryItem item = new InventoryItem();
            item.setProductId(rs.getInt("product_id"));
            item.setProductName(rs.getString("product_name"));
            item.setQuantity(rs.getInt("quantity_change"));
            item.setSupplierName(""); // Không có supplier_name, để trống hoặc có thể lấy từ nơi khác nếu cần
            item.setImportDate(rs.getDate("created_at"));
            list.add(item);
        }
        rs.close();
        ps.close();
        return list;
    }
    public void addInventoryItem(InventoryItem item, int supplierId) throws SQLException {
        String sql = "INSERT INTO inventory_transactions (product_id, quantity, supplier_id, import_date) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, item.getProductId());
        ps.setInt(2, item.getQuantity());
        ps.setInt(3, supplierId);
        ps.setDate(4, item.getImportDate());
        ps.executeUpdate();
        ps.close();
    }
} 
 
 
 
 
 
 