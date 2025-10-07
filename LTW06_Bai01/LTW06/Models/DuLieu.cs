using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;
namespace LTW06.Models
{
    public class DuLieu
    {
        static string strcon = "Data Source= DESKTOP-C0GC0F2 ;Database = QL_BANHANG_LTW ;User ID = sa; Password = 123 ;TrustServerCertificate = true ";
        SqlConnection con = new SqlConnection(strcon);
        public List<Loai> DSL = new List<Loai>();
        public List<SanPham> DSSP = new List<SanPham>();
        public List<KhachHang> DSKH = new List<KhachHang>();
        //public Deparment depart = new Deparment();
        public DuLieu()
        {
            ThietLap_DSL();
            ThietLap_DSSP();
            ThietLap_DSKH();
        }
        public void ThietLap_DSL()
        {
            SqlDataAdapter da = new SqlDataAdapter("select * from Loai", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            foreach (DataRow dr in dt.Rows)
            {
                var l = new Loai();
                l.MaLoai = dr["MaLoai"].ToString();
                l.TenLoai = dr["TenLoai"].ToString();
                DSL.Add(l);
            }
        }
        public void ThietLap_DSSP()
        {
            SqlDataAdapter da = new SqlDataAdapter("select * from SanPham", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            foreach (DataRow dp in dt.Rows)
            {
                var sp = new SanPham();
                sp.MaSP = dp["MaSP"].ToString();
                sp.TenSP = dp["TenSP"].ToString();
                sp.MaLoai = dp["MaLoai"].ToString();
                sp.MaNSX = dp["MaNSX"].ToString();
                sp.Gia = int.Parse(dp["Gia"].ToString());
                sp.Note = dp["Note"].ToString();
                sp.Hinh = dp["Hinh"].ToString();
                DSSP.Add(sp);
            }
        }

        public void ThietLap_DSKH()
        {
            SqlDataAdapter da = new SqlDataAdapter("select * from KhachHang", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            foreach (DataRow dk in dt.Rows)
            {
                var kh = new KhachHang();
                kh.MaKH = dk["MaKH"].ToString();
                kh.TenKH = dk["TenKH"].ToString();
                kh.SoDT = dk["SoDT"].ToString();
                kh.MatKhau = dk["MatKhau"].ToString();
                DSKH.Add(kh);
            }
        }
        //public void DetailPhongBan(int id)
        //{
        //    SqlDataAdapter da = new SqlDataAdapter(string.Format("select * from Department where DeptID = {0}", id), con);
        //    DataTable dt = new DataTable();
        //    da.Fill(dt);
        //    foreach (DataRow department in dt.Rows)
        //    {
        //        var dp = new Deparment();
        //        dp.DeptId = int.Parse(department["DeptID"].ToString());
        //        dp.DeptName = department["Name"].ToString();
        //        depart = dp;

        //    }
        //}
    }
}