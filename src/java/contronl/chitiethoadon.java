/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package contronl;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 *
 * @author pc
 */
@WebServlet(name = "chitiethoadon", urlPatterns = {"/chitiethoadon"})
public class chitiethoadon extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet chitiethoadon</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet chitiethoadon at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String mahd = request.getParameter("mahd");
        List<Map<String, Object>> chiTietList = new ArrayList<>();
        Map<String, Object> thongTinHD = new HashMap<>();

        String url = "jdbc:mysql://localhost:3306;databaseName=qlbanthucpham;encrypt=false";
        String user = "root";
        String pass = "";

        try (Connection conn = DriverManager.getConnection(url, user, pass)) {
            // ✅ Lấy thông tin hóa đơn
            String sqlHD = "SELECT mahd, makh, ngaylap, tongtien FROM hoadon WHERE mahd = ?";
            PreparedStatement psHD = conn.prepareStatement(sqlHD);
            psHD.setInt(1, Integer.parseInt(mahd));
            ResultSet rsHD = psHD.executeQuery();
            if (rsHD.next()) {
                thongTinHD.put("mahd", rsHD.getInt("mahd"));
                thongTinHD.put("makh", rsHD.getString("makh"));
                thongTinHD.put("ngaylap", rsHD.getDate("ngaylap"));
                thongTinHD.put("tongtien", rsHD.getInt("tongtien"));
            }

            // ✅ Lấy danh sách sản phẩm trong đơn
            String sqlCT = """
                SELECT sp.tensp, sp.anh, hd.soluong, hd.dongia,
                       (hd.soluong * hd.dongia) AS thanhtien
                FROM chitiet hd
                JOIN sanpham sp ON hd.masp = sp.masp
                WHERE hd.mahd = ?
            """;
            PreparedStatement psCT = conn.prepareStatement(sqlCT);
            psCT.setInt(1, Integer.parseInt(mahd));
            ResultSet rs = psCT.executeQuery();

            while (rs.next()) {
                Map<String, Object> item = new HashMap<>();
                item.put("tensp", rs.getString("tensp"));
                item.put("anh", rs.getString("anh"));
                item.put("soluong", rs.getInt("soluong"));
                item.put("dongia", rs.getInt("dongia"));
                item.put("thanhtien", rs.getInt("thanhtien"));
                chiTietList.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("thongTinHD", thongTinHD);
        request.setAttribute("chiTietList", chiTietList);
        request.getRequestDispatcher("chitietdon.jsp").forward(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
