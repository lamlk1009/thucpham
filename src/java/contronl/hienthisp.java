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

@WebServlet(name = "hienthisp", urlPatterns = {"/hienthisp"})
public class hienthisp extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String loai = request.getParameter("loai");
        daosp dao = new daosp();
        List<sanpham> list = null;

        try {
            if (loai == null) {
                // ✅ Khi vừa vào trang -> hiển thị ngẫu nhiên 4 sản phẩm
                list = dao.getRandomProducts(4);
                System.out.println("Hiển thị ngẫu nhiên 4 sản phẩm");
            } 
            else if (loai.equals("tatca")) {
                // ✅ Khi ấn nút “Tất cả” -> hiển thị toàn bộ sản phẩm
                list = dao.getAll();
                System.out.println("Hiển thị tất cả sản phẩm (" + list.size() + ")");
            } 
            else {
                // ✅ Khi chọn loại cụ thể
                list = dao.getByLoai(loai);
                System.out.println("Hiển thị loại: " + loai + " (" + list.size() + ")");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // ✅ Truyền danh sách sang JSP
        request.setAttribute("listSP", list);

        // ✅ Chuyển đến giao diện
        request.getRequestDispatcher("giaodien.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Hiển thị sản phẩm ngẫu nhiên, tất cả hoặc theo loại";
    }
}
