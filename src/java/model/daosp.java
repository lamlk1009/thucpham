package model;

import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class daosp {
    public Connection getconnect() throws ClassNotFoundException {
        String url = "jdbc:mysql://localhost:3306/qlbanthucpham";
        String user = "root";
        String pass = "";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(url, user, pass);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<sanpham> getAll() {
        List<sanpham> list = new ArrayList<>();
        String sql = "SELECT * FROM sanpham";
        try (Connection conn = getconnect();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                sanpham sp = new sanpham(
                    rs.getString("masp"),
                    rs.getString("tensp"),
                    rs.getString("maloai"),
                    rs.getInt("gia"),
                    rs.getString("donvitinh"),
                    rs.getDate("ngaysx"),
                    rs.getDate("hansd"),
                    rs.getString("mancc"),
                    rs.getInt("soluong"),
                    rs.getString("anh")
                );
                list.add(sp);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
public List<sanpham> getByLoai(String maloai) throws ClassNotFoundException, SQLException {
        List<sanpham> list = new ArrayList<>();
        String sql = "SELECT * FROM sanpham WHERE maloai=?";
        try (Connection conn = getconnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, maloai);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new sanpham(
                        rs.getString("masp"),
                        rs.getString("tensp"),
                        rs.getString("maloai"),
                        rs.getInt("gia"),
                        rs.getString("donvitinh"),
                        rs.getDate("ngaysx"),
                        rs.getDate("hansd"),
                        rs.getString("mancc"),
                        rs.getInt("soluong"),
                        rs.getString("anh")
                ));
            }
        }
        return list;
    }

    // ======== LẤY THEO MÃ SP ========
    public sanpham getById(String masp) {
        String sql = "SELECT * FROM sanpham WHERE masp = ?";
        try (Connection conn = getconnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, masp);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new sanpham(
                    rs.getString("masp"),
                    rs.getString("tensp"),
                    rs.getString("maloai"),
                    rs.getInt("gia"),
                    rs.getString("donvitinh"),
                    rs.getDate("ngaysx"),
                    rs.getDate("hansd"),
                    rs.getString("mancc"),
                    rs.getInt("soluong"),
                    rs.getString("anh")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // ======== THÊM SẢN PHẨM ========
    public boolean insert(sanpham sp) {
        String sql = "INSERT INTO sanpham VALUES (?,?,?,?,?,?,?,?,?,?)";
        try (Connection conn = getconnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sp.getMasp());
            ps.setString(2, sp.getTensp());
            ps.setString(3, sp.getMaloai());
            ps.setInt(4, sp.getGia());
            ps.setString(5, sp.getDonvitinh());
            ps.setDate(6, (Date) sp.getNgaysx());
            ps.setDate(7, (Date) sp.getHansd());
            ps.setString(8, sp.getMancc());
            ps.setInt(9, sp.getSoluong());
            ps.setString(10, sp.getAnh());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ======== CẬP NHẬT SẢN PHẨM ========
    public boolean update(sanpham sp) {
        String sql = "UPDATE sanpham SET tensp=?, maloai=?, gia=?, donvitinh=?, ngaysx=?, hansd=?, mancc=?, soluong=?, anh=? WHERE masp=?";
        try (Connection conn = getconnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sp.getTensp());
            ps.setString(2, sp.getMaloai());
            ps.setInt(3, sp.getGia());
            ps.setString(4, sp.getDonvitinh());
            ps.setDate(5, (Date) sp.getNgaysx());
            ps.setDate(6, (Date) sp.getHansd());
            ps.setString(7, sp.getMancc());
            ps.setInt(8, sp.getSoluong());
            ps.setString(9, sp.getAnh());
            ps.setString(10, sp.getMasp());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ======== XÓA SẢN PHẨM ========
    public boolean delete(String masp) {
        String sql = "DELETE FROM sanpham WHERE masp = ?";
        try (Connection conn = getconnect();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, masp);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
  public List<sanpham> getRandomProducts(int limit) throws SQLException, ClassNotFoundException {
    List<sanpham> list = new ArrayList<>();
    String sql = "SELECT * FROM sanpham ORDER BY RAND() LIMIT ?";

    try (Connection conn = getconnect();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, limit);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            list.add(new sanpham(
                rs.getString("masp"),
                rs.getString("tensp"),
                rs.getString("maloai"),
                rs.getInt("gia"),
                rs.getString("donvitinh"),
                rs.getDate("ngaysx"),
                rs.getDate("hansd"),
                rs.getString("mancc"),
                rs.getInt("soluong"),
                rs.getString("anh")
            ));
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}
public List<sanpham> timKiemGoiY(String keyword) {
    List<sanpham> list = new ArrayList<>();
    String sql = "SELECT masp, tensp FROM sanpham WHERE tensp LIKE ? LIMIT 5";
    try {
        PreparedStatement ps = getconnect().prepareStatement(sql);
        ps.setString(1, "%" + keyword + "%");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            sanpham sp = new sanpham();
            sp.setMasp(rs.getString("masp"));
            sp.setTensp(rs.getString("tensp"));
            list.add(sp);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}

}
