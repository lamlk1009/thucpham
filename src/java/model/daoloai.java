/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;
import java.sql. ResultSet;

/**
 *
 * @author pc
 */
public class daoloai {
     public Connection getconnect() throws ClassNotFoundException{
         String url="jdbc:mysql://localhost:3306/qlbanthucpham";
        String user="root";
        String pass="";
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(url, user, pass);
        }catch(SQLException e){}
        return null;
       
    }
     public List<loaisp> getAllLoai() {
        List<loaisp> list = new ArrayList<>();
        try {
            String sql = "SELECT * FROM loaisp";
            PreparedStatement ps = getconnect().prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new loaisp(rs.getString("maloai"), rs.getString("tenloai")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
     public loaisp getById(String maloai) {
        try {
            String sql = "SELECT * FROM loaisp WHERE maloai = ?";
            PreparedStatement ps = getconnect().prepareStatement(sql);
            ps.setString(1, maloai);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new loaisp(rs.getString("maloai"), rs.getString("tenloai"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insert(loaisp l) {
        try {
            String sql = "INSERT INTO loaisp(maloai, tenloai) VALUES (?, ?)";
            PreparedStatement ps = getconnect().prepareStatement(sql);
            ps.setString(1, l.getMaloai());
            ps.setString(2, l.getTenloai());
            
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            return false;
        }
    }

    public void update(loaisp l) {
        try {
            String sql = "UPDATE loaisp SET tenloai=?WHERE maloai=?";
            PreparedStatement ps = getconnect().prepareStatement(sql);
            ps.setString(1, l.getTenloai());
            
            ps.setString(2, l.getMaloai());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
     public void delete(String maloai) {
        try {
            String sql = "DELETE FROM loaisp WHERE maloai=?";
            PreparedStatement ps = getconnect().prepareStatement(sql);
            ps.setString(1, maloai);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
}
}
   

