package model;
import java.util.Date;



public class sanpham {
    private String masp;
    private String tensp;
    private String maloai;
    private int gia;
    private String donvitinh;
    private Date ngaysx;
    private Date hansd;
    private String mancc;
    private int soluong;
    private String anh;

    public sanpham() {}

    public sanpham(String masp, String tensp, String maloai, int gia, String donvitinh, Date ngaysx, Date hansd, String mancc, int soluong, String anh) {
        this.masp = masp;
        this.tensp = tensp;
        this.maloai = maloai;
        this.gia = gia;
        this.donvitinh = donvitinh;
        this.ngaysx = ngaysx;
        this.hansd = hansd;
        this.mancc = mancc;
        this.soluong = soluong;
        this.anh = anh;
    }

    public String getMasp() {
        return masp;
    }

    public void setMasp(String masp) {
        this.masp = masp;
    }

    public String getTensp() {
        return tensp;
    }

    public void setTensp(String tensp) {
        this.tensp = tensp;
    }

    public String getMaloai() {
        return maloai;
    }

    public void setMaloai(String maloai) {
        this.maloai = maloai;
    }

    public int getGia() {
        return gia;
    }

    public void setGia(int gia) {
        this.gia = gia;
    }

    public String getDonvitinh() {
        return donvitinh;
    }

    public void setDonvitinh(String donvitinh) {
        this.donvitinh = donvitinh;
    }

    public Date getNgaysx() {
        return ngaysx;
    }

    public void setNgaysx(Date ngaysx) {
        this.ngaysx = ngaysx;
    }

    public Date getHansd() {
        return hansd;
    }

    public void setHansd(Date hansd) {
        this.hansd = hansd;
    }

    public String getMancc() {
        return mancc;
    }

    public void setMancc(String mancc) {
        this.mancc = mancc;
    }

    public int getSoluong() {
        return soluong;
    }

    public void setSoluong(int soluong) {
        this.soluong = soluong;
    }

    public String getAnh() {
        return anh;
    }

    public void setAnh(String anh) {
        this.anh = anh;
    }

    
}
