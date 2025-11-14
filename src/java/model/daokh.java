/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
public class daokh {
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

    public List<khachhang> getAll() {
        List<khachhang> list = new ArrayList<>();
        try {
            String sql = "SELECT * FROM khachhang";
            PreparedStatement ps = getconnect().prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new khachhang(
                    rs.getString("makh"),
                    rs.getString("tenkh"),
                    rs.getInt("sdt"),
                    rs.getString("diachi"),
                        rs.getString("user"),
                        rs.getString("pass")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public khachhang getById(String makh) {
        try {
            String sql = "SELECT * FROM khachhang WHERE makh = ?";
            PreparedStatement ps = getconnect().prepareStatement(sql);
            ps.setString(1, makh);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new khachhang(
                    rs.getString("makh"),
                    rs.getString("tenkh"),
                    rs.getInt("sdt"),
                    rs.getString("diachi"),
                        rs.getString("user"),
                        rs.getString("pass")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

   

   

    public void delete(String makh) {
        try {
            String sql = "DELETE FROM khachhang WHERE makh=?";
            PreparedStatement ps = getconnect().prepareStatement(sql);
            ps.setString(1, makh);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public khachhang checkLogin(String user, String pass) {
    try {
        String sql = "SELECT * FROM khachhang WHERE user=? AND pass=?";
        PreparedStatement ps = getconnect().prepareStatement(sql);
        ps.setString(1, user);
        ps.setString(2, pass);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return new khachhang(
                rs.getString("makh"),
                rs.getString("tenkh"),
                rs.getInt("sdt"),
                rs.getString("diachi"),
                    rs.getString("user"),
                rs.getString("pass")
            );
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return null;
}

public boolean kiemTraUser(String user) {
    try {
        String sql = "SELECT * FROM khachhang WHERE user=?";
        PreparedStatement ps = getconnect().prepareStatement(sql);
        ps.setString(1, user);
        ResultSet rs = ps.executeQuery();
        return rs.next();
    } catch (Exception e) {
        e.printStackTrace();
    }
    return false;
}

public void themKhachHang(khachhang kh, String user) {
    try {
        String sql = "INSERT INTO khachhang(makh, tenkh, sdt, diachi, user, pass) VALUES (?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = getconnect().prepareStatement(sql);
        ps.setString(1, kh.getMakh());
        ps.setString(2, kh.getTenkh());
        ps.setInt(3, kh.getSdt());
        ps.setString(4, kh.getDiachi());
        ps.setString(5, user);
        ps.setString(6, kh.getPass());
        ps.executeUpdate();
    } catch (Exception e) {
        e.printStackTrace();
    }
}

public String taoMaKhachHangTuDong() {
    try {
        String sql = "SELECT MAX(makh) FROM khachhang";
        PreparedStatement ps = getconnect().prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            String maxMa = rs.getString(1);
            if (maxMa != null) {
                int so = Integer.parseInt(maxMa.substring(2)) + 1;
                return String.format("KH%03d", so);
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return "KH001";
}

}
