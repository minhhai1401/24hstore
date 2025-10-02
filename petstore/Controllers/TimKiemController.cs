using System;
using _24hstore.Models;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using PagedList;
using System.Text.RegularExpressions;

namespace petstore.Controllers
{
    public class TimKiemController : Controller
    {
        MyDataDataContext data = new MyDataDataContext();

        [HttpGet]
        public ActionResult TimKiem(int? page, string search)
        {
            if (search == null || search == "" || search == " ")
            {
                TempData["thongbaodetrrong"] = "Không được để trống khi tìm kiếm";
                return View();
            }

            if (search.Length > 30)
            {
                TempData["thongbaododai"] = "Độ dài vượt quá 30 kí tự";
                return View();
            }

            if (page == null) page = 1;
            var lstSP = data.SanPhams.Where(n => n.tensp.Contains(search));
            int pageSize = 8; // Tăng số sản phẩm mỗi trang
            int pageNum = page ?? 1;
            ViewBag.Search = search;
            return View(lstSP.ToPagedList(pageNum, pageSize));
        }

        public ActionResult KQ(int? page, string search, string searchby)
        {
            if (string.IsNullOrWhiteSpace(search))
            {
                TempData["thongbaodetrrong"] = "Không được để trống khi tìm kiếm";
                return RedirectToAction("TimKiem");
            }

            if (search.Length > 30)
            {
                TempData["thongbaododai"] = "Độ dài vượt quá 30 kí tự";
                return RedirectToAction("TimKiem");
            }

            if (page == null) page = 1;
            int pageSize = 8;
            int pageNum = page ?? 1;

            IQueryable<SanPham> query = null;

            switch (searchby)
            {
                case "giakm":
                    // Kiểm tra xem search có phải là số hợp lệ không
                    if (decimal.TryParse(search, out decimal price))
                    {
                        query = data.SanPhams.Where(n => n.giakhuyenmai <= price);
                    }
                    else
                    {
                        TempData["thongbao"] = "Vui lòng nhập giá hợp lệ";
                        return RedirectToAction("TimKiem");
                    }
                    break;

                case "danhmuc":
                    // Tìm kiếm theo tên danh mục
                    query = data.SanPhams.Where(n => n.DanhMuc.tendanhmuc.Contains(search));
                    if (!query.Any())
                    {
                        TempData["thongbao"] = "Không tìm thấy danh mục phù hợp";
                        return RedirectToAction("TimKiem");
                    }
                    break;

                default: // Tìm theo tên sản phẩm
                    query = data.SanPhams.Where(n => n.tensp.Contains(search));
                    if (!query.Any())
                    {
                        TempData["thongbao"] = "Không tìm thấy sản phẩm phù hợp";
                        return RedirectToAction("TimKiem");
                    }
                    break;
            }

            ViewBag.Search = search;
            ViewBag.Searchby = searchby;
            var result = query.OrderBy(n => n.masp).ToPagedList(pageNum, pageSize);

            if (!result.Any())
            {
                TempData["thongbao"] = "Không tìm thấy kết quả phù hợp";
            }

            return View(result);
        }

        // Thêm action để lấy danh sách danh mục cho dropdown
        public JsonResult GetCategories(string term)
        {
            var categories = data.DanhMucs
                .Where(c => c.tendanhmuc.Contains(term))
                .Select(c => new { id = c.idDanhmuc, name = c.tendanhmuc })
                .ToList();
            return Json(categories, JsonRequestBehavior.AllowGet);
        }
    }
}