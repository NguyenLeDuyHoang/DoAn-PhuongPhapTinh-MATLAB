# Đồ án môn Thực hành Phương Pháp Tính - MATLAB

## 1. Giới thiệu
Ứng dụng **PPTinhApp** được xây dựng trên nền tảng MATLAB App Designer nhằm giải quyết trực quan 5 nhóm bài toán phương pháp tính cơ bản mà không yêu cầu người dùng viết câu lệnh. Chương trình áp dụng kiến trúc mô-đun hóa, tách biệt rõ ràng giữa giao diện (`PPTinhApp.m`, `PPTinhApp.xml`), lớp hàm xử lý sự kiện – kiểm tra dữ liệu đầu vào và lớp các hàm thuật toán số độc lập (`.m`).

## 2. Các chức năng chính
Ứng dụng gồm 6 thẻ chức năng (*TabGroup*):

1. **Giới thiệu nhóm:** Hiển thị thông tin đồ án và danh sách thành viên thực hiện.
2. **Tìm nghiệm (`f(x) = 0`):**
   - Cài đặt 3 phương pháp: **Chia đôi** (`chiaDoi`), **Lặp đơn** (`lapDon`) và **Newton / Tiếp tuyến** (`newtonTiepTuyen`).
   - Hỗ trợ vẽ đồ thị kiểm tra khoảng phân li nghiệm `[a, b]`, xuất bảng quá trình lặp và phát hiện đổi dấu do gián đoạn.
3. **Nội suy:**
   - Cài đặt **Nội suy Newton** dùng bảng tỷ sai phân (`noiSuyNewton`) và **Nội suy Lagrange** (`noiSuyLagrange`).
   - Hiển thị đa thức ở cả dạng đặc trưng và dạng khai triển rút gọn, dự đoán giá trị tại `xq`, cảnh báo ngoại suy và vẽ đồ thị đối chiếu.
4. **Hồi quy (Bình phương bé nhất):**
   - Cài đặt 5 mô hình: **Tuyến tính** (`y = a + bx`), **Hàm mũ** (`y = a*b^x`), **Mũ e** (`y = a*e^(bx)`), **Lũy thừa** (`y = a*x^b`) và **Logarit** (`y = a + b*ln(x)`).
   - Tự động tính hệ số xác định `R^2` trên dữ liệu gốc, dự đoán giá trị và vẽ đường cong hồi quy.
5. **Đạo hàm số:**
   - Cài đặt **Xấp xỉ tiến** (`O(h)`, `O(h^2)`), **Xấp xỉ lùi** (`O(h)`, `O(h^2)`) và **Xấp xỉ trung tâm** (`O(h^2)`, `O(h^4)`).
   - Hỗ trợ cả hai nguồn đầu vào là hàm số `f(x)` và bảng dữ liệu rời rạc `(x, y)`, kèm đồ thị tiếp tuyến xấp xỉ.
6. **Tích phân số:**
   - Cài đặt **Hình thang** (`tichPhanHinhThang`), **Simpson 1/3** (`tichPhanSimpson13`, `N` chẵn) và **Simpson 3/8** (`tichPhanSimpson38`, `N` chia hết cho 3).
   - Hỗ trợ cả hàm số `f(x)` và bảng dữ liệu `(x, y)`, đối chiếu kết quả với hàm `integral` của MATLAB và tô màu miền tích phân.


## 3. Cấu trúc mã nguồn
~~~text
DoAn-PhuongPhapTinh-MATLAB/
├── PPTinhApp.m, PPTinhApp.xml          # Giao diện chính App Designer
├── khoiTaoApp.m                        # Khởi tạo giá trị mặc định & thông tin nhóm
├── xuLy*.m, capNhat*.m, baoLoi.m       # Điều phối giao diện & xử lý ngoại lệ
├── veNghiem.m, giaTriThuc.m            # Hỗ trợ vẽ đồ thị
├── phanTichHam.m, docSo.m, docDaySo.m  # Phân tích biểu thức & kiểm tra dữ liệu vào
├── chiaDoi.m, lapDon.m,                # Nhóm hàm Tìm nghiệm
│   newtonTiepTuyen.m
├── noiSuyNewton.m, noiSuyLagrange.m,   # Nhóm hàm Nội suy & xuất chuỗi đa thức
│   chuoiDaThuc.m, chuoiNewton.m,
│   chuoiLagrange.m
├── hoiQuyTuyenTinh.m, hoiQuyHamMu.m,   # Nhóm hàm Hồi quy & tính R^2
│   hoiQuyMuE.m, hoiQuyLuyThua.m,
│   hoiQuyLogarit.m, tinhR2.m
├── daoHamTien.m, daoHamLui.m,          # Nhóm hàm Đạo hàm số
│   daoHamTrungTam.m, daoHamDuLieu.m
├── tichPhanHinhThang.m,                # Nhóm hàm Tích phân số
│   tichPhanSimpson13.m,
│   tichPhanSimpson38.m
├── kiemThu.m                           # Kịch bản kiểm thử tự động các phương pháp
└── README.md                           # Tài liệu giới thiệu & hướng dẫn sử dụng

~~~

---

## 4. Hướng dẫn sử dụng

1. Clone hoặc tải mã nguồn về máy:
~~~bash
git clone https://github.com/NguyenLeDuyHoang/DoAn-PhuongPhapTinh-MATLAB.git
~~~
2. Mở **MATLAB R2026b**, chọn thư mục dự án làm **Current Folder**.
3. Chạy ứng dụng bằng lệnh sau trong **Command Window** (hoặc mở `PPTinhApp` trong App Designer rồi nhấn **Run**):
~~~matlab
PPTinhApp
~~~
4. Để chạy bộ kiểm thử tự động đối chiếu toàn bộ thuật toán với giá trị giải tích tham chiếu, gõ vào **Command Window**:
~~~matlab
kiemThu
~~~

---

## 5. Danh sách thành viên thực hiện

| STT | Họ và tên | MSSV | Nhiệm vụ chính |
| :-: | :--- | :---: | :--- |
| 1 | Nguyễn Lê Duy Hoàng | 24207013 | Giao diện, lập trình thuật toán số & quản lý GitHub |
| 2 | Lư Minh Nhật | 24207056 | Cơ sở lý thuyết, lưu đồ thuật toán & hoàn thiện báo cáo |
| 3 | Nguyễn Thanh Phong | 24207058 | Kiểm thử thuật toán, tổng hợp minh họa & biên soạn báo cáo |
| 4 | Hồ Nguyễn Thành Phát | 24207079 | Giao diện MATLAB App Designer, lập trình & tích hợp mã nguồn |
| :-: | :--- | :-: | :--- |
| 1 | Hồ Nguyễn Thành Phát | 24207079 | Giao diện và Code |
| 2 | Nguyễn Lê Duy Hoàng | 24207013 | Giao diện và Code |
| 3 | Lư Minh Nhật | 24207046 | Báo cáo |
| 4 | Nguyễn Thanh Phong | 24207058 | Báo cáo |

