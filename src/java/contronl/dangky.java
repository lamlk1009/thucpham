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
import jakarta.servlet.http.HttpSession;
import model.daokh;
import model.khachhang;

/**
 *
 * @author pc
 */
@WebServlet(name = "dangky", urlPatterns = {"/dangky"})
public class dangky extends HttpServlet {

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
            out.println("<title>Servlet dangky</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet dangky at " + request.getContextPath() + "</h1>");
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
        processRequest(request, response);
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
         request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
         String tenkh = request.getParameter("tenkh");
        String user = request.getParameter("user");
        String sdtStr = request.getParameter("sdt");
        String diachi = request.getParameter("diachi");
        String pass = request.getParameter("pass");

        daokh dao = new daokh();

        // Kiểm tra trùng username
        if (dao.kiemTraUser(user)) {
            request.setAttribute("message", "⚠️ Tên đăng nhập đã tồn tại!");
            request.getRequestDispatcher("dangnhap.jsp").forward(request, response);
            return;
        }

        // Chuyển số điện thoại sang int an toàn
        int sdt = 0;
        try {
            sdt = Integer.parseInt(sdtStr);
        } catch (NumberFormatException e) {
            request.setAttribute("message", "Số điện thoại không hợp lệ!");
            request.getRequestDispatcher("dangnhap.jsp").forward(request, response);
            return;
        }

        // Tạo mã khách tự động (VD: KH001, KH002, ...)
        String makh = dao.taoMaKhachHangTuDong();

        // Tạo đối tượng khách hàng mới
        khachhang kh = new khachhang(makh, tenkh, sdt, diachi, user, pass);

        // Thêm khách hàng mới vào DB
        dao.themKhachHang(kh, user);

        // Tự động đăng nhập sau khi đăng ký
        HttpSession session = request.getSession();
        session.setAttribute("user", user);
        session.setAttribute("tenkh", tenkh);
        session.setAttribute("loginMessage", "🎉 Đăng ký & đăng nhập thành công!");

        // Quay lại giao diện chính
        response.sendRedirect("giaodien.jsp");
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
