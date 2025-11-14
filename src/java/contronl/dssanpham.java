/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package contronl;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.daosp;
import model.sanpham;

/**
 *
 * @author pc
 */
@WebServlet(name = "dssanpham", urlPatterns = {"/dssanpham"})
public class dssanpham extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        daosp dao = new daosp();
        String action = request.getParameter("action");
        String masp = request.getParameter("masp");

        try {
            if ("delete".equals(action) && masp != null) {
                // Xóa sản phẩm theo mã
                dao.delete(masp);
            }

            // Lấy danh sách sản phẩm sau khi xóa (hoặc load bình thường)
            List<sanpham> ds = dao.getAll();
            request.setAttribute("dsSP", ds);
            request.getRequestDispatcher("danhsachsp.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi xử lý sản phẩm: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Servlet quản lý danh sách sản phẩm (hiển thị, xóa)";
    }
}
