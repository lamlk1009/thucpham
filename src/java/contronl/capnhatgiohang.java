package contronl;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import model.sanpham;

@WebServlet("/capnhatgiohang")
public class capnhatgiohang extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<sanpham> gioHang = (List<sanpham>) session.getAttribute("gioHang");
        if (gioHang == null) {
            gioHang = new ArrayList<>();
        }

        // --- 🧠 XỬ LÝ CẬP NHẬT TỰ ĐỘNG (AJAX) ---
        String maspAjax = request.getParameter("masp");
        String slAjax = request.getParameter("soluong");

        if (maspAjax != null && slAjax != null) {
            try {
                int sl = Integer.parseInt(slAjax);
                for (sanpham sp : gioHang) {
                    if (sp.getMasp().equals(maspAjax)) {
                        sp.setSoluong(sl);
                        break;
                    }
                }
                session.setAttribute("gioHang", gioHang);
            } catch (NumberFormatException e) {
                // bỏ qua nếu lỗi
            }
            // không redirect nếu là AJAX
            return;
        }

        // --- XÓA sản phẩm ---
        String maspXoa = request.getParameter("xoa");
        if (maspXoa != null) {
            gioHang.removeIf(sp -> sp.getMasp().equals(maspXoa));
            session.setAttribute("gioHang", gioHang);
            response.sendRedirect("thanhtoan.jsp");
            return;
        }

        // --- CẬP NHẬT SỐ LƯỢNG KHI NHẤN NÚT ---
        for (sanpham sp : gioHang) {
            String slParam = request.getParameter("soluong_" + sp.getMasp());
            if (slParam != null) {
                try {
                    int sl = Integer.parseInt(slParam);
                    sp.setSoluong(sl);
                } catch (NumberFormatException e) {
                    // bỏ qua nếu lỗi nhập
                }
            }
        }

        // --- THANH TOÁN ---
        String hanhdong = request.getParameter("hanhdong");
        if ("thanhtoan".equals(hanhdong)) {
            String[] chonMua = request.getParameterValues("chonMua");
            if (chonMua == null) {
                request.setAttribute("thongbao", "Vui lòng chọn sản phẩm để thanh toán!");
                request.getRequestDispatcher("thanhtoan.jsp").forward(request, response);
                return;
            }

            List<sanpham> spDaChon = new ArrayList<>();
            for (String masp : chonMua) {
                for (sanpham sp : gioHang) {
                    if (sp.getMasp().equals(masp)) {
                        spDaChon.add(sp);
                    }
                }
            }

            // 🧾 Lưu đơn hàng vào CSDL
            String makh = (String) session.getAttribute("makh"); // mã khách hàng đang đăng nhập
            if (makh == null) makh = "KH001"; // tạm cho giá trị mặc định nếu chưa đăng nhập

            double tongTien = 0;
            for (sanpham sp : spDaChon) {
                tongTien += sp.getGia() * sp.getSoluong();
            }

            try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/tenCSDL", "root", "");
                 PreparedStatement psDonHang = conn.prepareStatement(
                     "INSERT INTO donhang(makh, tongtien) VALUES(?, ?)",
                     Statement.RETURN_GENERATED_KEYS)) {

                psDonHang.setString(1, makh);
                psDonHang.setDouble(2, tongTien);
                psDonHang.executeUpdate();

                ResultSet rs = psDonHang.getGeneratedKeys();
                int madon = 0;
                if (rs.next()) madon = rs.getInt(1);

                PreparedStatement psCT = conn.prepareStatement(
                    "INSERT INTO chitietdonhang(madon, masp, soluong, giaban) VALUES (?, ?, ?, ?)");
                for (sanpham sp : spDaChon) {
                    psCT.setInt(1, madon);
                    psCT.setString(2, sp.getMasp());
                    psCT.setInt(3, sp.getSoluong());
                    psCT.setDouble(4, sp.getGia());
                    psCT.executeUpdate();
                }
                psCT.close();

            } catch (Exception e) {
                e.printStackTrace();
            }

            // Xóa giỏ hàng sau khi thanh toán
            session.removeAttribute("gioHang");

            // ✅ Sau khi lưu, chuyển qua trang xem đơn hàng
            response.sendRedirect("xemdonhang.jsp");
            return;
        }

        // --- CẬP NHẬT BÌNH THƯỜNG ---
        session.setAttribute("gioHang", gioHang);
        response.sendRedirect("thanhtoan.jsp");
    }
}
