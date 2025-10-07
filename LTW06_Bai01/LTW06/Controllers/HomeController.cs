using LTW06.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace LTW06.Controllers
{
    public class HomeController : Controller
    {
        //
        // GET: /Home/

        public ActionResult Index()
        {
            return View();
        }
      
        DuLieu csdl = new DuLieu();
        public ActionResult ShowDSSP()
        {
            List<SanPham> ds = csdl.DSSP;
            return View(ds);
        }
        public PartialViewResult MenuLoai()
        {
            var ds = csdl.DSL.ToList();
            return PartialView("MenuLoai", ds);
        }

        public ActionResult SanPhamTheoLoai(string id)
        {
            var sanPhamTheoLoai = csdl.DSSP.Where(sp => sp.MaLoai.Trim() == id.Trim()).ToList();
            return View(sanPhamTheoLoai);
        }

        public ActionResult ChiTietSP(string id)
        {
            if (string.IsNullOrWhiteSpace(id))
                return HttpNotFound();

            id = id.Trim();                   
            var sp = csdl.DSSP.FirstOrDefault(s => s.MaSP != null && s.MaSP.Trim() == id);
            if (sp == null) return HttpNotFound();

            return View(sp);
        }
    }
}




