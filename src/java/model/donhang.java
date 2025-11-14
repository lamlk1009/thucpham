package model;

import java.util.Date;

public class donhang {
    private int madh;
    private String makh;
    private Date ngaydat;
    private int tongtien;

    public donhang() {}

    public donhang(int madh, String makh, Date ngaydat, int tongtien) {
        this.madh = madh;
        this.makh = makh;
        this.ngaydat = ngaydat;
        this.tongtien = tongtien;
    }

    public int getMadh() { return madh; }
    public void setMadh(int madh) { this.madh = madh; }

    public String getMakh() { return makh; }
    public void setMakh(String makh) { this.makh = makh; }

    public Date getNgaydat() { return ngaydat; }
    public void setNgaydat(Date ngaydat) { this.ngaydat = ngaydat; }

    public int getTongtien() { return tongtien; }
    public void setTongtien(int tongtien) { this.tongtien = tongtien; }
}
