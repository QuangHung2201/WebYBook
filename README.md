# WebYBook

Ứng dụng nhà sách trực tuyến:

- **Frontend:** React + Vite
- **Backend:** Java 17 + Spring Boot + MySQL/MariaDB

Email: admin@webybook.vn
Mật khẩu: Admin@123

## Chạy nhanh bằng Docker (khuyến nghị)

Yêu cầu: Docker + Docker Compose.

```bash
cp .env.example .env
docker compose up -d --build
```

Sau khi các container healthy:

- Giao diện người dùng: <http://localhost:8081>
- API backend: <http://localhost:8080/api/v1>
- MySQL: `localhost:3307` (database `webybook`)

Docker tự nạp schema và dữ liệu mẫu từ `Backend/database/init/`:

- `01-schema.sql`: toàn bộ bảng của nhánh `admin`.
- `02-seed.sql`: tài khoản demo, 32 sách kèm ảnh bìa, voucher, đơn hàng,
  đánh giá, giỏ hàng và wishlist.

Tài khoản demo:

| Vai trò | Email | Mật khẩu |
| --- | --- | --- |
| Quản trị viên | `admin@webybook.vn` | `Admin@123` |
| Khách hàng | `user@webybook.vn` | `User@123` |
| Khách hàng | `thuhang@example.com` | `User@123` |
| Khách hàng (bị khóa) | `minhquan@example.com` | `User@123` |

Lệnh hữu ích:

```bash
make up          # build + chạy
make down        # dừng
make logs        # xem log
make reset-db    # xoá volume, nạp lại schema + seed
```

Xem hướng dẫn triển khai AWS tại [DEPLOY_AWS.md](DEPLOY_AWS.md).

## Lỗi thường gặp khi mở frontend

- **Mở nhầm cổng `8080`**: đây là API backend, trình duyệt sẽ hiện JSON
  `Chưa xác thực hoặc token không hợp lệ`. Giao diện nằm ở
  <http://localhost:8081>.
- **Token cũ sau khi reset database**: đăng xuất rồi đăng nhập lại, hoặc xoá
  dữ liệu trang web (localStorage) của `localhost:8081`.
- **Trình duyệt còn cache bundle cũ**: nhấn `Ctrl + Shift + R` để tải lại.
- Nếu trang admin báo lỗi 401, ứng dụng sẽ tự đăng xuất và yêu cầu đăng nhập
  lại thay vì giữ phiên không hợp lệ.

## Yêu cầu

Danh sách đầy đủ môi trường và thư viện xem tại
[REQUIREMENTS.md](REQUIREMENTS.md).

- Node.js 18+ và npm
- JDK 17+
- MySQL 8+ hoặc MariaDB

## 1. Cấu hình Backend

Tạo database rỗng:

```sql
CREATE DATABASE webybook
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
```

Không import file `Backend/database/dump-bookstore_db-202611032137.sql` vào
database này. Đây là dump schema `bookstore_db`, không phải schema xác thực
hiện tại của Backend.

Sao chép file cấu hình mẫu:

```powershell
cd Backend
Copy-Item .env.example .env
```

Mở `Backend/.env` và sửa tối thiểu:

```env
DB_URL=jdbc:mysql://localhost:3306/webybook
DB_USERNAME=root
DB_PASSWORD=your_mysql_password
JWT_SECRET=your-secret-with-at-least-32-bytes
```

## 2. Chạy Backend

Tại thư mục `Backend`:

```powershell
.\mvnw.cmd spring-boot:run
```

Backend chạy tại `http://localhost:8080`.

## 3. Cấu hình và chạy Frontend

Mở terminal mới:

```powershell
cd FrontEnd
Copy-Item .env.example .env
npm install
npm run dev
```

Frontend chạy tại `http://localhost:5173`.

Frontend dùng API Backend cho xác thực và các nghiệp vụ quản trị đã triển khai.
Cấu hình trong `FrontEnd/.env`:

```envcd
VITE_DATA_SOURCE=api
VITE_AUTH_DATA_SOURCE=api
VITE_API_BASE_URL=http://localhost:8080/api/v1
```
 
Các API nghiệp vụ khách hàng cho catalog, giỏ hàng, đặt hàng, đánh giá, voucher
và liên hệ đã được kết nối với Backend và database. Thanh toán trực tuyến hiện
chỉ mô phỏng; đơn COD được lưu với trạng thái `pending`.

## Kiểm thử và build

Backend:

```powershell
cd Backend
.\mvnw.cmd test
```

Frontend:

```powershell
cd FrontEnd
npm run lint
npm run build
```

Không commit các file `.env`.
