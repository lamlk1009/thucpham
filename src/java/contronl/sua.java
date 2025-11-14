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

@WebServlet(name = "sua", urlPatterns = {"/sua"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1MB
                 maxFileSize = 5 * 1024 * 1024,   // 5MB
                 maxRequestSize = 10 * 1024 * 1024) // 10MB
public class sua extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String masp = request.getParameter("masp");
        daosp daoSP = new daosp();
        daoloai daoLoai = new daoloai();

        try {
            sanpham sp = daoSP.getById(masp);
            List<loaisp> dsLoai = daoLoai.getAllLoai();

            if (sp == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND,
                        "Không tìm thấy sản phẩm có mã: " + masp);
                return;
            }

            request.setAttribute("sp", sp);
            request.setAttribute("dsLoai", dsLoai);
            request.getRequestDispatcher("suasp.jsp").forward(request, response);

        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Lỗi khi tải dữ liệu sản phẩm!");
        }
    }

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
            int gia = Integer.parseInt(request.getParameter("gia"));
            String donvitinh = request.getParameter("donvitinh");
            Date ngaysx = Date.valueOf(request.getParameter("ngaysx"));
            Date hansd = Date.valueOf(request.getParameter("hansd"));
            String mancc = request.getParameter("mancc");
            int soluong = Integer.parseInt(request.getParameter("soluong"));

            // Upload ảnh (nếu có file mới)
            Part filePart = request.getPart("anh");
            String fileName = null;
            if (filePart != null && filePart.getSize() > 0) {
                fileName = new File(filePart.getSubmittedFileName()).getName();
                String uploadPath = getServletContext().getRealPath("/anh");
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                filePart.write(uploadPath + File.separator + fileName);
            } else {
                // Nếu không upload ảnh mới => giữ ảnh cũ
                fileName = request.getParameter("anhcu");
            }

            // Tạo đối tượng sản phẩm
            sanpham sp = new sanpham(masp, tensp, maloai, gia, donvitinh,
                                     ngaysx, hansd, mancc, soluong, fileName);

            // Cập nhật vào DB
            daosp daoSP = new daosp();
            boolean check = daoSP.update(sp);

            if (check) {
                response.sendRedirect("dssanpham");
            } else {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                        "Cập nhật sản phẩm thất bại!");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Lỗi khi cập nhật sản phẩm: " + e.getMessage());
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet xử lý sửa thông tin sản phẩm (có ảnh và đơn vị tính)";
    }
}
