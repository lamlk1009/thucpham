package contronl;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import model.daosp;
import model.sanpham;

@WebServlet(name = "muahang", urlPatterns = {"/muahang"})
public class muahang extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String masp = request.getParameter("masp");
        int soluong = 1; // mặc định
        try {
            soluong = Integer.parseInt(request.getParameter("soluong"));
        } catch (Exception e) {
            soluong = 1;
        }

        HttpSession session = request.getSession();
        String user = (String) session.getAttribute("user");

        // Nếu chưa đăng nhập
        if (user == null) {
            session.setAttribute("loginMessage", "⚠️ Vui lòng đăng nhập để mua hàng!");
            response.sendRedirect("dangnhap.jsp");
            return;
        }

        daosp dao = new daosp();
        sanpham sp = dao.getById(masp);

        if (sp == null) {
            session.setAttribute("loginMessage", "Không tìm thấy sản phẩm!");
            response.sendRedirect("giaodien.jsp");
            return;
        }

        // Gán số lượng
        sp.setSoluong(soluong);

        // Lấy giỏ hàng hiện tại
        List<sanpham> giohang = (List<sanpham>) session.getAttribute("giohang");
        if (giohang == null) {
            giohang = new ArrayList<>();
        }

        boolean existed = false;
        for (sanpham item : giohang) {
            if (item.getMasp().equals(sp.getMasp())) {
                // Nếu đã có thì cộng dồn số lượng
                item.setSoluong(item.getSoluong() + soluong);
                existed = true;
                break;
            }
        }

        if (!existed) {
            giohang.add(sp);
        }
session.setAttribute("loginMessage", "✅ Đã thêm " + sp.getTensp() + " (" + soluong + ") vào giỏ hàng!");
        session.setAttribute("giohang", giohang);
        

        // Quay về trang sản phẩm (có thể đổi sang trang chi tiết)
        response.sendRedirect("giaodien.jsp");
    }
}
