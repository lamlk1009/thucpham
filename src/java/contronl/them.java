package contronl;

import java.io.File;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import model.daoloai;
import model.daosp;
import model.loaisp;
import model.sanpham;

@WebServlet(name = "them", urlPatterns = {"/them"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1MB
                 maxFileSize = 5 * 1024 * 1024,   // 5MB
                 maxRequestSize = 10 * 1024 * 1024) // 10MB
public class them extends HttpServlet {

    // ====== HIỂN THỊ FORM THÊM ======
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        daoloai daoLoai = new daoloai();
        List<loaisp> dsLoai = daoLoai.getAllLoai(); // Lấy danh sách loại sản phẩm
        request.setAttribute("dsLoai", dsLoai);
        request.getRequestDispatcher("themsp.jsp").forward(request, response);
    }

    // ====== XỬ LÝ THÊM SẢN PHẨM ======
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            // Lấy dữ liệu từ form
            String masp = request.getParameter("masp");
            String tensp = request.getParameter("tensp");
            String maloai = request.getParameter("maloai");
            String donvitinh = request.getParameter("donvitinh");
            String giaStr = request.getParameter("gia");
            String ngaysxStr = request.getParameter("ngaysx");
            String hansdStr = request.getParameter("hansd");
            String mancc = request.getParameter("mancc");
            String soluongStr = request.getParameter("soluong");

            // Kiểm tra dữ liệu bắt buộc
            if (masp == null || masp.isEmpty() || tensp == null || tensp.isEmpty()) {
                request.setAttribute("error", "❌ Vui lòng nhập đầy đủ thông tin sản phẩm!");
                loadLoaiVaForward(request, response);
                return;
            }

            // Ép kiểu dữ liệu
            int gia;
            int soluong;
            try {
                gia = Integer.parseInt(giaStr);
                soluong = Integer.parseInt(soluongStr);
            } catch (NumberFormatException ex) {
                request.setAttribute("error", "❌ Giá hoặc số lượng không hợp lệ!");
                loadLoaiVaForward(request, response);
                return;
            }

            Date ngaysx;
            Date hansd;
            try {
                ngaysx = Date.valueOf(ngaysxStr);
                hansd = Date.valueOf(hansdStr);
            } catch (IllegalArgumentException ex) {
                request.setAttribute("error", "❌ Ngày sản xuất hoặc hạn sử dụng không hợp lệ!");
                loadLoaiVaForward(request, response);
                return;
            }

            // Kiểm tra trùng mã
            daosp daoSP = new daosp();
            if (daoSP.getById(masp) != null) {
                request.setAttribute("error", "❌ Mã sản phẩm '" + masp + "' đã tồn tại. Vui lòng nhập mã khác!");
                loadLoaiVaForward(request, response);
                return;
            }

            // Xử lý upload ảnh (nếu có)
            Part filePart = request.getPart("anh");
            String fileName = null;
            if (filePart != null && filePart.getSize() > 0) {
                fileName = new File(filePart.getSubmittedFileName()).getName();
                String uploadPath = getServletContext().getRealPath("/uploads");
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                filePart.write(uploadPath + File.separator + fileName);
            }

            // Tạo đối tượng sản phẩm mới
            sanpham sp = new sanpham(masp, tensp, maloai, gia, donvitinh,
                                     ngaysx, hansd, mancc, soluong, fileName);

            // Thêm sản phẩm vào DB
            boolean check = daoSP.insert(sp);
            if (check) {
                response.sendRedirect("dssanpham");
            } else {
                request.setAttribute("error", "❌ Thêm sản phẩm thất bại!");
                loadLoaiVaForward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Lỗi khi thêm sản phẩm: " + e.getMessage());
        }
    }

    // ====== HÀM HỖ TRỢ LOAD LẠI LOẠI ======
    private void loadLoaiVaForward(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        daoloai daoLoai = new daoloai();
        List<loaisp> dsLoai = daoLoai.getAllLoai();
        request.setAttribute("dsLoai", dsLoai);
        request.getRequestDispatcher("themsp.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Servlet xử lý thêm sản phẩm mới (có ảnh và đơn vị tính)";
    }
}
