using PagedList;
using _24hstore.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using System.Data.Entity;
namespace _24hstore.Controllers
{
    public class QLDonHangController : BaseController
    {
        MyDataDataContext data = new MyDataDataContext();

        public ActionResult Index(int? page, string status, DateTime? searchDate)
        {
            if (page == null) page = 1;
            int pageSize = 5;
            int pageNum = page ?? 1;

            // Bắt đầu với tất cả đơn hàng
            var donhangs = data.DonHangs.AsQueryable();

            // Lọc theo trạng thái nếu có
            if (!string.IsNullOrEmpty(status))
            {
                donhangs = donhangs.Where(d => d.giaohang.ToLower() == status.ToLower());
            }

            // Lọc theo ngày nếu có - đã sửa để tương thích với LINQ to SQL
            if (searchDate.HasValue)
            {
                var dateValue = searchDate.Value.Date;
                donhangs = donhangs.Where(d =>
                    d.ngaydat.HasValue &&
                    d.ngaydat.Value.Year == dateValue.Year &&
                    d.ngaydat.Value.Month == dateValue.Month &&
                    d.ngaydat.Value.Day == dateValue.Day);
            }

            // Tính tổng doanh thu từ các đơn hàng đã giao thành công
            decimal TongDoanhThu = data.ChiTietDonHangs
                .Where(m => m.status == 1)  // Chỉ lấy các đơn đã giao thành công (status = 1)
                .Sum(n => (n.soluong * n.gia) ?? 0);
            ViewBag.TotalRevenue = TongDoanhThu;

            // Thống kê số lượng đơn hàng theo từng trạng thái
            var allOrders = data.DonHangs.AsQueryable();
            ViewBag.TotalOrders = allOrders.Count();
            ViewBag.WaitingOrders = allOrders.Count(d => d.giaohang == "chờ xử lý");
            ViewBag.ProcessingOrders = allOrders.Count(d => d.giaohang == "đang xử lý");
            ViewBag.DeliveringOrders = allOrders.Count(d => d.giaohang == "đang giao");
            ViewBag.CompletedOrders = allOrders.Count(d => d.giaohang == "giao thành công");
            ViewBag.CancelledOrders = allOrders.Count(d => d.giaohang == "hủy");

            // Lưu trạng thái lọc hiện tại để highlight nút được chọn
            ViewBag.CurrentStatus = status;

            // Thêm ToList() trước ToPagedList() để tránh lỗi
            return View(donhangs.ToList().ToPagedList(pageNum, pageSize));
        }

        [HttpPost]
        public ActionResult Index(FormCollection collection, int? page)
        {
            try
            {
                if (page == null) page = 1;
                var ngaydat = DateTime.Parse(collection["DonTheoNgay"].ToString());

                // Chuyển hướng đến action GET với tham số searchDate
                return RedirectToAction("Index", new { page = page, searchDate = ngaydat });
            }
            catch (Exception)
            {
                // Xử lý lỗi nếu ngày không hợp lệ
                TempData["Error"] = "Ngày không hợp lệ";
                return RedirectToAction("Index");
            }
        }

        //---------Detail-------------

        public ActionResult DetailsCTDH(int id)
        {
            var results = (from t1 in data.ChiTietDonHangs
                           join t2 in data.DonHangs
                           on new { t1.madon } equals
                               new { t2.madon }
                           where t2.madon == id
                           select t1).ToList();

            List<KhachHang> khachhang = data.KhachHangs.ToList();
            List<DonHang> donhang = data.DonHangs.ToList();

            List<ChiTietDonHang> ctdh = data.ChiTietDonHangs.ToList();
            List<SanPham> sanpham = data.SanPhams.ToList();

            var ViewKH = from kh in khachhang
                         join dh in donhang
    on kh.makh equals dh.makh
                         where dh.madon == id && kh.makh == dh.makh
                         select new ViewModel
                         {
                             khachhang = kh,
                             donhang = dh
                         };

            var ViewSP = from sp in sanpham
                         join ct in ctdh
      on sp.masp equals ct.masp
                         where ct.madon == id && sp.masp == ct.masp
                         select new ViewModel
                         {
                             sanpham = sp,
                             ctdh = ct
                         };


            ViewBag.ViewChiTietDH = ViewKH;
            ViewBag.ViewSP = ViewSP;

            return View(results);
        }

        //---------Edit-Don Hang------------

        public ActionResult Edit(int id)
        {
            var E_category = data.DonHangs.First(m => m.madon == id);
            return View(E_category);
        }
        [HttpPost]
        public ActionResult Edit(int id, FormCollection collection)
        {
            var danhmuc = data.DonHangs.First(m => m.madon == id);
            var E_tendanhmuc = collection["giaohang"];
            var ngaygiao = String.Format("{0:MM/dd/yyyy}", collection["NgayGiao"]);
            danhmuc.madon = id;
            if (string.IsNullOrEmpty(E_tendanhmuc))
            {
                TempData["Errnull"] = "Du lieu khong duoc de trong!";
            }
            else
            {
                danhmuc.giaohang = E_tendanhmuc;
                danhmuc.ngaygiao = DateTime.Parse(ngaygiao);
                UpdateModel(danhmuc);

                if (E_tendanhmuc == "giao thành công")
                {
                    var ctdh = data.ChiTietDonHangs.Where(m => m.madon == id).ToList();
                    foreach (var item in ctdh)
                    {
                        item.status = 1;
                        UpdateModel(item);
                    }
                }
                else
                {
                    var ctdh = data.ChiTietDonHangs.Where(m => m.madon == id).ToList();
                    foreach (var item in ctdh)
                    {
                        item.status = 0;
                        UpdateModel(item);
                    }
                }

                data.SubmitChanges();
                return RedirectToAction("Index");
            }
            return this.Edit(id);
        }

        //---------Delete------------

        // GET: Admin/QLDonHang/Delete/5
        public ActionResult Delete(int id)
        {
            try
            {
                // Find the order with the given ID
                var donHang = data.DonHangs.FirstOrDefault(n => n.madon == id);

                if (donHang == null)
                {
                    return HttpNotFound();
                }

                return View(donHang);
            }
            catch (Exception ex)
            {
                return View("Error", new HandleErrorInfo(ex, "QLDonHang", "Delete"));
            }
        }

        // POST: Admin/QLDonHang/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(int id)
        {
            try
            {
                // Instead of deleting the order, mark it as cancelled
                var donHang = data.DonHangs.FirstOrDefault(n => n.madon == id);

                if (donHang == null)
                {
                    return HttpNotFound();
                }

                // Update order status to "hủy" instead of deleting
                donHang.giaohang = "Hủy";
                data.SubmitChanges();

                // Add a success message to TempData
                TempData["SuccessMessage"] = "Đơn hàng #" + id + " đã được hủy thành công!";

                return RedirectToAction("Index");
            }
            catch (Exception ex)
            {
                return View("Error", new HandleErrorInfo(ex, "QLDonHang", "Delete"));
            }
        }   

    }
}