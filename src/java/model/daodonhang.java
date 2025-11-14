/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author pc
 * 
 */
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class daodonhang {
     public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/ten_csdl_cua_ban", // 🔹 Sửa lại tên CSDL
            "root", // 🔹 Sửa user nếu cần
            ""      // 🔹 Sửa password nếu có
        );
    }

    // 📥 Thêm đơn hàng mới
    public void themDonHang(donhang dh) throws Exception {
        Connection conn = getConnection();
        String sql = "INSERT INTO donhang (makh, ngaydat, tongtien) VALUES (?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, dh.getMakh());
        ps.setDate(2, new java.sql.Date(dh.getNgaydat().getTime()));
        ps.setInt(3, dh.getTongtien());
        ps.executeUpdate();
        ps.close();
        conn.close();
    }

    // 📤 Lấy tất cả đơn hàng
    public List<donhang> getAllDonHang() throws Exception {
        List<donhang> ds = new ArrayList<>();
        Connection conn = getConnection();
        String sql = "SELECT * FROM donhang ORDER BY madh DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            donhang dh = new donhang(
                rs.getInt("madh"),
                rs.getString("makh"),
                rs.getDate("ngaydat"),
                rs.getInt("tongtien")
            );
            ds.add(dh);
        }
        rs.close();
        ps.close();
        conn.close();
        return ds;
    }
}
