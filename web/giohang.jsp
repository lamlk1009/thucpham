<%@page contentType="text/html;charset=UTF-8"%>
<%@page import="java.util.*, model.sanpham"%>

<%
    List<sanpham> giohang = (List<sanpham>) session.getAttribute("giohang");
%>

<h2 style="text-align:center;">🛒 Giỏ hàng của bạn</h2>

<table border="1" width="80%" align="center" style="border-collapse:collapse;">
    <tr style="background-color:#28a745; color:white;">
        <th>Chọn</th>
        <th>Ảnh</th>
        <th>Tên sản phẩm</th>
        <th>Giá</th>
        <th>Số lượng</th>
        <th>Thành tiền</th>
        <th>Xóa</th>
    </tr>

<%
if (giohang != null && !giohang.isEmpty()) {
    for (sanpham sp : giohang) {
        double thanhTien = sp.getGia() * sp.getSoluong();
%>
<tr align="center" data-id="<%=sp.getMasp()%>">
    <td>
        <input type="checkbox" class="chonMua" data-id="<%=sp.getMasp()%>" onchange="capNhatTongTien()">
    </td>
    <td><img src="anh/<%=sp.getAnh()%>" width="80"></td>
    <td><%=sp.getTensp()%></td>
    <td class="gia"><%=sp.getGia()%></td>
    <td>
        <input type="number" class="soluong" 
               data-id="<%=sp.getMasp()%>" 
               value="<%=sp.getSoluong()%>" 
               min="1" style="width:60px;">
    </td>
    <td class="thanhtien"><%=thanhTien%></td>
    <td><a href="xoagiohang?masp=<%=sp.getMasp()%>" style="color:red;">Xóa</a></td>
</tr>
<% } 
} else { %>
<tr><td colspan="7" align="center">Giỏ hàng trống!</td></tr>
<% } %>
</table>

<!-- Tổng tiền -->
<div style="text-align:center; margin-top:20px;">
    <h3>Tổng cộng: <span id="tongtien">0</span>đ</h3>
</div>

<!-- Chọn phương thức thanh toán -->
<div style="text-align:center; margin-top:15px;">
    <form action="capnhatgiohang" method="post">
        <label>
            <input type="radio" name="phuongthuc" value="nganhang" required>
            Thanh toán qua ngân hàng
        </label>
        &nbsp;&nbsp;
        <label>
            <input type="radio" name="phuongthuc" value="cod" required>
            Nhận hàng mới trả tiền (COD)
        </label>
        <br><br>
        <button type="submit" name="hanhdong" value="thanhtoan"
                style="background-color:#28a745; color:white; padding:10px 20px; border:none;
                       border-radius:8px; cursor:pointer;">
            Thanh toán
        </button>
    </form>
</div>

<!-- Nút quay lại trang chủ -->
<div style="text-align:center; margin-top:25px;">
    <form action="hienthisp" method="get">
        <input type="hidden" name="loai" value="tatca">
        <button type="submit"
                style="background-color:#007bff; color:white; padding:10px 20px; border:none;
                       border-radius:8px; cursor:pointer;">
            ← Tiếp tục mua sắm
        </button>
    </form>
</div>

<!-- Script tính tổng tiền theo checkbox -->
<script>
function capNhatTongTien() {
    let tong = 0;
    document.querySelectorAll('.chonMua').forEach(cb => {
        if(cb.checked) {
            const row = cb.closest('tr');
            const thanhTien = parseFloat(row.querySelector('.thanhtien').textContent.replace(/,/g, '')) || 0;
            tong += thanhTien;
        }
    });
    document.getElementById('tongtien').textContent = tong.toLocaleString();
}

// Cập nhật thành tiền khi thay đổi số lượng
document.querySelectorAll('.soluong').forEach(input => {
    input.addEventListener('change', () => {
        const row = input.closest('tr');
        const gia = parseFloat(row.querySelector('.gia').textContent);
        const soluong = parseInt(input.value);
        const thanhTien = gia * soluong;
        row.querySelector('.thanhtien').textContent = thanhTien.toLocaleString();

        // Cập nhật tổng tiền theo checkbox
        capNhatTongTien();

        // Gửi AJAX cập nhật server
        const masp = input.dataset.id;
        fetch('capnhatgiohang', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: `masp=${masp}&soluong=${soluong}`
        });
    });
});
</script>
