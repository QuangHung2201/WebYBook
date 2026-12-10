# EC2 demo: tất cả trong Docker, SQL nằm trong image MySQL

Bộ này dùng cho demo nhanh:

- **MySQL chạy trong Docker**, image đã chứa `01-schema.sql` + `02-seed.sql`.
- **Không dùng RDS**, không cần cài MySQL trên EC2.
- **Không dùng volume dài hạn**: `/var/lib/mysql` là `tmpfs`, dữ liệu mất khi
  container bị xoá/restart.
- Backend + frontend pull image từ Docker Hub.
- Chỉ cần mở cổng `80` và `22` trên Security Group.

> Đây là môi trường demo. Không dùng cho production vì dữ liệu sẽ mất.

---

## 1. Image cần có trên Docker Hub

```text
dothaison1/webybook-mysql-demo:latest
dothaison1/webybook-backend:latest
dothaison1/webybook-frontend:latest
```

MySQL demo image được build từ:

```bash
docker build \
  -f deploy/ec2-demo/mysql/Dockerfile \
  -t dothaison1/webybook-mysql-demo:latest \
  Backend/database/init
```

Build/push lại khi SQL thay đổi:

```bash
docker build \
  -f deploy/ec2-demo/mysql/Dockerfile \
  -t dothaison1/webybook-mysql-demo:latest \
  Backend/database/init
docker push dothaison1/webybook-mysql-demo:latest
```

---

## 2. Chuẩn bị EC2

- Ubuntu 24.04, t3.small là đủ cho demo.
- Security Group mở:
  - `22` từ IP của bạn
  - `80` từ `0.0.0.0/0`
  - Không cần mở `8080`, `3306`
- Gắn Elastic IP nếu muốn URL ổn định.

Cài Docker:

```bash
chmod +x bootstrap.sh
./bootstrap.sh
```

Sau đó logout/login SSH lại.

---

## 3. Copy file deploy lên EC2

Trên máy local:

```bash
scp -i key.pem -r deploy/ec2-demo ubuntu@<EC2_IP>:/tmp/webybook-demo
```

Trên EC2:

```bash
sudo rm -rf /opt/webybook-demo
sudo mv /tmp/webybook-demo /opt/webybook-demo
sudo chown -R $USER:$USER /opt/webybook-demo
cd /opt/webybook-demo
```

---

## 4. Cấu hình

```bash
cp .env.example .env
chmod 600 .env
nano .env
```

Điền:

```env
DOCKERHUB_USER=dothaison1
IMAGE_TAG=latest

MYSQL_ROOT_PASSWORD=root123
MYSQL_PASSWORD=webybook123

JWT_SECRET=<openssl rand -base64 48>
CORS_ALLOWED_ORIGINS=http://<EC2_IP>
PASSWORD_RESET_URL=http://<EC2_IP>/reset-password

VNPAY_TMN_CODE=EVE0ERE4
VNPAY_HASH_SECRET=<hash-secret>
VNPAY_PAYMENT_URL=https://sandbox.vnpaytest.vn/paymentv2/vpcpay.html
VNPAY_RETURN_URL=http://<EC2_IP>/api/v1/payments/vnpay-return
VNPAY_FRONTEND_RETURN_URL=http://<EC2_IP>/payment/vnpay-return
```

Hoặc để `deploy.sh` tự điền IP:

```bash
# Giữ nguyên __PUBLIC_IP__ trong .env
chmod +x deploy.sh
./deploy.sh
```

---

## 5. Chạy demo

```bash
./deploy.sh
```

Mở:

```text
http://<EC2_IP>/
```

Tài khoản demo:

```text
Admin:    admin@webybook.vn / Admin@123
Customer: user@webybook.vn  / User@123
```

---

## 6. Reset dữ liệu demo

Vì MySQL dùng `tmpfs`, chỉ cần xoá container:

```bash
./deploy.sh --reset
```

Hoặc:

```bash
docker compose down --remove-orphans
docker compose up -d
```

Lần `up` tiếp theo MySQL sẽ chạy lại `01-schema.sql` + `02-seed.sql` và có dữ liệu mẫu mới.

---

## 7. Cập nhật image mới

```bash
cd /opt/webybook-demo
docker compose pull
docker compose up -d --remove-orphans
docker image prune -f
```

Nếu SQL thay đổi, build/push lại `webybook-mysql-demo` rồi reset:

```bash
docker compose pull
./deploy.sh --reset
```

---

## 8. Lưu ý VNPay

- `VNPAY_RETURN_URL` phải là URL public nhìn từ trình duyệt:
  `http://<EC2_IP>/api/v1/payments/vnpay-return`
- Nginx trong image frontend sẽ proxy `/api/` sang backend.
- Nếu VNPay sandbox từ chối HTTP/IP, dùng domain + HTTPS hoặc một tunnel
  public (Cloudflare Tunnel/ngrok) rồi đổi 3 URL trong `.env`.
- Đơn VNPay được tự động ghi nhận `paid`; đơn COD admin xác nhận sau khi giao.

---

## 9. Production thì dùng bộ khác

Bộ này cố ý không lưu dữ liệu. Khi cần chạy thật, dùng:

```text
deploy/ec2/   # backend + frontend + RDS, dữ liệu lâu dài
```
