package contronl;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.daoloai;
import model.loaisp;

@WebServlet(name = "dsloai", urlPatterns = {"/dsloai", "/themloai", "/sualoai", "/xoaloai"})
public class dsloai extends HttpServlet {

    daoloai dao = new daoloai();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getServletPath();

        switch (action) {
            case "/themloai":
                request.getRequestDispatcher("themloai.jsp").forward(request, response);
                break;

            case "/sualoai":
                hienThiFormSua(request, response);
                break;

            case "/xoaloai":
                xoaLoai(request, response);
                break;

            default:
                hienThiDanhSach(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getServletPath();

        switch (action) {
            case "/themloai":
                themLoai(request, response);
                break;

            case "/sualoai":
                suaLoai(request, response);
                break;

            default:
                hienThiDanhSach(request, response);
                break;
        }
    }

    // ===== HIỂN THỊ DANH SÁCH =====
    private void hienThiDanhSach(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<loaisp> dsLoai = dao.getAllLoai();
        request.setAttribute("dsLoai", dsLoai);
        request.getRequestDispatcher("dsloai.jsp").forward(request, response);
    }

    // ===== THÊM LOẠI SẢN PHẨM =====
    private void themLoai(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String maloai = request.getParameter("maloai");
        String tenloai = request.getParameter("tenloai");

        loaisp ck = dao.getById(maloai);
        if (ck != null) {
            request.setAttribute("error", "❌ Mã loại '" + maloai + "' đã tồn tại!");
            request.getRequestDispatcher("themloai.jsp").forward(request, response);
            return;
        }

        loaisp l = new loaisp(maloai, tenloai);
        dao.insert(l);
        response.sendRedirect("dsloai");
    }

    // ===== HIỂN THỊ FORM SỬA =====
    private void hienThiFormSua(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String maloai = request.getParameter("maloai");
        loaisp l = dao.getById(maloai);
        request.setAttribute("loai", l);
        request.getRequestDispatcher("sualoai.jsp").forward(request, response);
    }

    // ===== CẬP NHẬT LOẠI =====
    private void suaLoai(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String maloai = request.getParameter("maloai");
        String tenloai = request.getParameter("tenloai");

        loaisp l = new loaisp(maloai, tenloai);
        dao.update(l);

        response.sendRedirect("dsloai");
    }

    // ===== XÓA LOẠI =====
    private void xoaLoai(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String maloai = request.getParameter("maloai");
        dao.delete(maloai);
        response.sendRedirect("dsloai");
    }
}
