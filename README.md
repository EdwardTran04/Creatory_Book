# Creatory - Hệ thống quản lý thư viện sách điện tử

## Tổng quan
Creatory là một hệ thống quản lý thư viện sách điện tử được phát triển bằng PHP và MySQL. Hệ thống cho phép người dùng đăng ký, đăng nhập, tìm kiếm, mượn sách và quản lý tài khoản. Đồng thời, admin có thể quản lý sách, người dùng và xem thống kê.

## Tính năng chính

### Dành cho người dùng (Client)
- **Đăng ký/Đăng nhập**: Tạo tài khoản mới hoặc đăng nhập vào hệ thống
- **Trang chủ**: Hiển thị sách mới nhất và sách phổ biến
- **Tìm kiếm sách**: Tìm kiếm sách theo tên hoặc danh mục
- **Xem chi tiết sách**: Thông tin chi tiết về sách, mô tả, link tải
- **Mượn sách**: Mượn sách với thời hạn 30 ngày
- **Quản lý tài khoản**: Xem và chỉnh sửa thông tin cá nhân
- **Danh mục sách**: Duyệt sách theo các danh mục khác nhau
- **Đánh giá sách**: Viết đánh giá và bình luận về sách
- **Kệ sách cá nhân**: Xem danh sách sách đã mượn

### Dành cho quản trị viên (Admin)
- **Dashboard**: Thống kê tổng quan với biểu đồ
- **Quản lý sách**: Thêm, sửa, xóa sách
- **Quản lý người dùng**: Thêm, xóa tài khoản người dùng
- **Quản lý danh mục**: Phân loại sách theo danh mục
- **Thống kê**: Xem báo cáo lượt truy cập, tải xuống, đánh giá

## Cấu trúc dự án

```
Creatory/
├── App/
│   ├── Admin/                 # Giao diện quản trị
│   │   ├── dashboard.php      # Trang tổng quan
│   │   ├── quanlisach.php     # Quản lý sách
│   │   ├── themsach.php       # Thêm sách mới
│   │   └── partition/         # Các thành phần chung
│   ├── Client/                # Giao diện người dùng
│   │   ├── homepage.php       # Trang chủ
│   │   ├── chitiet.php        # Chi tiết sách
│   │   ├── danhmuc.php        # Danh mục sách
│   │   └── partition/         # Các thành phần chung
│   ├── Process/               # Xử lý logic
│   │   ├── dangki.php         # Xử lý đăng ký
│   │   ├── dangnhap.php       # Xử lý đăng nhập
│   │   └── Admin/             # Xử lý logic admin
│   └── public/                # Tài nguyên tĩnh
│       ├── style.css          # CSS chung
│       ├── styleAd.css        # CSS admin
│       └── script.js          # JavaScript
├── config/
│   └── database.php           # Cấu hình database
├── Connection/
│   └── connection.php         # Kết nối database
├── database/
│   └── creatory (1).sql      # File SQL tạo database
└── uploads/                   # Thư mục lưu ảnh sách
```

## Cơ sở dữ liệu

### Các bảng chính:
- **taikhoan**: Thông tin người dùng
- **book**: Thông tin sách
- **danhmuc**: Danh mục sách
- **muon**: Lịch sử mượn sách
- **danhgia**: Đánh giá sách
- **luottai**: Lịch sử tải sách

### Quan hệ:
- Một người dùng có thể mượn nhiều sách
- Một sách thuộc một danh mục
- Một người dùng có thể đánh giá nhiều sách

## Cài đặt

### Yêu cầu hệ thống:
- PHP 7.4 trở lên
- MySQL 5.7 trở lên hoặc MariaDB 10.2 trở lên
- Web server (Apache/Nginx)
- XAMPP/WAMP/LAMP (khuyến nghị)

### Hướng dẫn cài đặt:

1. **Clone dự án:**
   ```bash
   git clone [repository-url]
   cd Creatory
   ```

2. **Cấu hình database:**
   - Tạo database mới tên `creatory`
   - Import file `database/creatory (1).sql` vào database
   - Cập nhật thông tin kết nối trong `config/database.php` nếu cần

3. **Cấu hình web server:**
   - Đặt thư mục dự án vào thư mục web server
   - Đảm bảo thư mục `uploads/` có quyền ghi

4. **Truy cập ứng dụng:**
   - Mở trình duyệt và truy cập: `http://localhost/Creatory`
   - Đăng nhập admin: Sử dụng tài khoản có sẵn trong database

## Sử dụng

### Đăng ký tài khoản mới:
1. Truy cập trang chủ
2. Click "Đăng ký"
3. Điền thông tin cá nhân
4. Xác nhận đăng ký

### Mượn sách:
1. Đăng nhập vào hệ thống
2. Tìm kiếm sách mong muốn
3. Click "Xem chi tiết"
4. Click "Mượn sách"
5. Sách sẽ được thêm vào kệ sách cá nhân

### Quản lý sách (Admin):
1. Đăng nhập với tài khoản admin
2. Truy cập "Quản lý sách"
3. Thêm/sửa/xóa sách
4. Upload ảnh bìa sách

## Danh mục sách hiện có:
1. **Văn học - Tiểu thuyết**: Các tác phẩm văn chương kinh điển
2. **Sách kinh doanh**: Kiến thức về quản lý, tài chính
3. **Sách tâm lý - kỹ năng**: Phát triển bản thân, kỹ năng sống
4. **Sách trinh thám**: Tiểu thuyết trinh thám, phá án
5. **Sách ngoại ngữ**: Tài liệu học ngoại ngữ

## Công nghệ sử dụng:
- **Backend**: PHP 7.4+
- **Database**: MySQL/MariaDB
- **Frontend**: HTML5, CSS3, JavaScript, Bootstrap
- **Charts**: Chart.js
- **Server**: Apache/Nginx

## Bảo mật:
- Mã hóa mật khẩu (cần cải thiện)
- Xác thực người dùng
- Kiểm tra quyền truy cập
- Xử lý SQL injection (cần cải thiện)

## Phát triển tiếp:
- [ ] Cải thiện bảo mật (hash password, prepared statements)
- [ ] Thêm tính năng tìm kiếm nâng cao
- [ ] Thêm API REST
- [ ] Responsive design tốt hơn
- [ ] Thêm tính năng thông báo
- [ ] Hệ thống đánh giá sao
- [ ] Tích hợp thanh toán (nếu cần)

## Liên hệ:
- Dự án được phát triển bởi nhóm Creatory
- Email: [minhquanqni2004@gmail.com]
- GitHub: [https://github.com/EdwardTran04]


