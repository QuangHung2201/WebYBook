# Deploy WebYBook lên EC2 bằng image Docker Hub

Cách này **không build trên EC2**. EC2 chỉ pull 2 image:

- `dothaison1/webybook-backend:latest`
- `dothaison1/webybook-frontend:latest`

MySQL dùng RDS bên ngoài. Nginx trong image frontend proxy `/api/` sang backend.

```
Browser
  │ HTTP :80
  ▼
EC2
  ├── webybook-frontend (Nginx :80) ──/api/──► webybook-backend (:8080 nội bộ)
  └── webybook-backend ──JDBC :3306──► RDS MySQL
```

> Nếu chưa có domain, dùng tạm public IP / Elastic IP với HTTP.
> Khi có domain + HTTPS, chỉ cần đổi 3 biến URL trong `.env` rồi chạy lại.

---

## 1. Chuẩn bị EC2

- Ubuntu Server 24.04 LTS, t3.small hoặc t3.medium.
- Security Group mở:
  - `22` từ IP của bạn
  - `80` từ `0.0.0.0/0`
  - Không mở `8080`, `3306`
- Gắn Elastic IP để IP không đổi.

Cài Docker:

```bash
chmod +x bootstrap.sh
./bootstrap.sh
```

Sau đó logout/login SSH lại để dùng Docker không cần `sudo`.

---

## 2. Chuẩn bị RDS MySQL

Tạo RDS MySQL 8, database `webybook`, cùng VPC với EC2.
Security Group của RDS chỉ cho phép cổng `3306` từ Security Group của EC2.

Nạp schema + seed từ EC2:

```bash
sudo apt install -y mysql-client

mysql --default-character-set=utf8mb4 \
  -h <rds-endpoint> -u <rds-user> -p \
  < /opt/webybook/Backend/database/init/01-schema.sql

mysql --default-character-set=utf8mb4 \
  -h <rds-endpoint> -u <rds-user> -p webybook \
  < /opt/webybook/Backend/database/init/02-seed.sql
```

> Nếu không cần dữ liệu mẫu, bỏ qua file seed.
> `JPA_DDL_AUTO=validate` yêu cầu schema phải có trước khi backend khởi động.

---

## 3. Copy file deploy lên EC2

Trên máy local:

```bash
scp -i key.pem -r deploy/ec2 ubuntu@<EC2_IP>:/tmp/webybook-deploy
```

Trên EC2:

```bash
sudo rm -rf /opt/webybook
sudo mv /tmp/webybook-deploy /opt/webybook
sudo chown -R $USER:$USER /opt/webybook
cd /opt/webybook
```

Nếu muốn nạp schema từ EC2, copy thêm thư mục `Backend/database/init`:

```bash
# Trên máy local
scp -i key.pem -r Backend/database ubuntu@<EC2_IP>:/tmp/webybook-db

# Trên EC2
sudo mkdir -p /opt/webybook/Backend
sudo mv /tmp/webybook-db /opt/webybook/Backend/database
sudo chown -R $USER:$USER /opt/webybook/Backend
```

---

## 4. Tạo file môi trường

```bash
cd /opt/webybook
cp .env.example .env
chmod 600 .env
nano .env
```

Điền các giá trị thật:

```env
DOCKERHUB_USER=dothaison1
IMAGE_TAG=latest

DB_URL=jdbc:mysql://<rds-endpoint>:3306/webybook?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Ho_Chi_Minh&useSSL=true
DB_USERNAME=<rds-user>
DB_PASSWORD=<rds-password>
JPA_DDL_AUTO=validate

JWT_SECRET=<openssl rand -base64 48>
CORS_ALLOWED_ORIGINS=http://<EC2_IP>
PASSWORD_RESET_URL=http://<EC2_IP>/reset-password

VNPAY_TMN_CODE=EVE0ERE4
VNPAY_HASH_SECRET=<hash-secret>
VNPAY_PAYMENT_URL=https://sandbox.vnpaytest.vn/paymentv2/vpcpay.html
VNPAY_RETURN_URL=http://<EC2_IP>/api/v1/payments/vnpay-return
VNPAY_FRONTEND_RETURN_URL=http://<EC2_IP>/payment/vnpay-return
```

Có thể tự điền IP công khai:

```bash
PUBLIC_IP=$(curl -fsS http://checkip.amazonaws.com | tr -d '\n')
sed -i "s|__PUBLIC_IP__|$PUBLIC_IP|g" .env
```

---

## 5. Pull image và chạy

```bash
chmod +x deploy.sh
./deploy.sh
```

Hoặc:

```bash
docker compose pull
docker compose up -d --remove-orphans
docker compose ps
```

Kiểm tra:

```bash
curl -I http://localhost/
curl http://localhost/healthz
curl "http://localhost/api/v1/books?limit=1"
docker compose logs -f backend
```

Mở trình duyệt:

```text
http://<EC2_IP>/
```

---

## 6. Cập nhật phiên bản mới

Khi Docker Hub có image mới:

```bash
cd /opt/webybook
docker compose pull
docker compose up -d --remove-orphans
docker image prune -f
```

Nếu muốn ghim phiên bản, đổi `IMAGE_TAG` sang tag cụ thể, ví dụ:

```env
IMAGE_TAG=4557610
```

---

## 7. Khi có domain + HTTPS

Đổi trong `.env`:

```env
CORS_ALLOWED_ORIGINS=https://your-domain.com
PASSWORD_RESET_URL=https://your-domain.com/reset-password
VNPAY_RETURN_URL=https://your-domain.com/api/v1/payments/vnpay-return
VNPAY_FRONTEND_RETURN_URL=https://your-domain.com/payment/vnpay-return
```

Rồi chạy lại:

```bash
docker compose up -d
```

Có thể dùng ALB + ACM hoặc Nginx/Certbot trên EC2. Nếu dùng Nginx host,
đổi cổng frontend trong `docker-compose.yml` thành `127.0.0.1:8081:80`.

---

## 8. Bảo mật

- [ ] Đổi mật khẩu admin seed `Admin@123`.
- [ ] Khoá/xoá tài khoản demo trước khi dùng thật.
- [ ] `JWT_SECRET` đủ mạnh, không dùng giá trị mẫu.
- [ ] `chmod 600 .env`, không commit `.env`.
- [ ] RDS không public, chỉ mở 3306 cho Security Group EC2.
- [ ] Không mở 8080/3306 ra Internet.
- [ ] Bật HTTPS trước khi dùng thật.
- [ ] Kiểm tra VNPay return URL đúng IP/domain hiện tại.

---

## 9. Tự động build/push image bằng GitHub Actions

Workflow `.github/workflows/docker-publish.yml` sẽ build và push khi có push
lên `main` hoặc `admin`, hoặc chạy tay bằng `workflow_dispatch`.

Thêm 2 repository secrets trên GitHub:

- `DOCKERHUB_USERNAME=dothaison1`
- `DOCKERHUB_TOKEN=<Docker Hub Personal Access Token>`
