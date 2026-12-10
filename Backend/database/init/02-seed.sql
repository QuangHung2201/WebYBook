-- WebYBook sample data for schema.sql (branch admin)
-- Demo accounts: admin@webybook.vn / Admin@123, user@webybook.vn / User@123
SET NAMES utf8mb4;
USE `webybook`;

INSERT INTO `roles` (`id`,`name`,`description`) VALUES
  (1,'CUSTOMER','Khách hàng'),
  (2,'ADMIN','Quản trị viên')
ON DUPLICATE KEY UPDATE `name`=VALUES(`name`);

INSERT INTO `users` (`id`,`role_id`,`full_name`,`email`,`password_hash`,`phone`,`status`,`created_at`) VALUES
  (1,2,'Quản trị viên','admin@webybook.vn','$2a$10$dl4QqwvdN9iH1szo8ymSKevWmekP99dMGf8ONVs.XHrA/ZcMWYdhW','0900000001','active','2025-01-01 08:00:00'),
  (2,1,'Nguyễn Văn An','user@webybook.vn','$2a$10$tsghW0A91sTt8QEmgB62v.xoARfSI/Iw1kt0VAwHewMWDDXlh21Se','0912345678','active','2025-01-02 08:00:00'),
  (3,1,'Trần Thị Thu Hằng','thuhang@example.com','$2a$10$tsghW0A91sTt8QEmgB62v.xoARfSI/Iw1kt0VAwHewMWDDXlh21Se','0987654321','active','2025-01-03 08:00:00'),
  (4,1,'Lê Minh Quân','minhquan@example.com','$2a$10$tsghW0A91sTt8QEmgB62v.xoARfSI/Iw1kt0VAwHewMWDDXlh21Se','0977000111','locked','2025-01-04 08:00:00')
ON DUPLICATE KEY UPDATE `full_name`=VALUES(`full_name`);

INSERT INTO `user_addresses` (`id`,`user_id`,`recipient_name`,`phone`,`address`,`ward`,`district`,`city`,`is_default`) VALUES
  (1,2,'Nguyễn Văn An','0912345678','12 Nguyễn Huệ','Phường Sài Gòn','Quận 1','TP. Hồ Chí Minh',1),
  (2,3,'Trần Thị Thu Hằng','0987654321','78 Trần Phú','Phường Hải Châu','Quận Hải Châu','Đà Nẵng',1),
  (3,3,'Trần Thị Thu Hằng','0987654321','25 Lý Thường Kiệt','Phường Cửa Nam','Quận Hoàn Kiếm','Hà Nội',0);

INSERT INTO `categories` (`id`,`name`,`description`) VALUES
  (1,'Văn học','Tiểu thuyết, truyện ngắn, thơ và tác phẩm kinh điển.'),
  (2,'Kinh tế - Kinh doanh','Khởi nghiệp, quản trị, tài chính và đầu tư.'),
  (3,'Kỹ năng sống','Phát triển bản thân, giao tiếp và thói quen tích cực.'),
  (4,'Công nghệ thông tin','Lập trình, kiến trúc phần mềm và khoa học máy tính.'),
  (5,'Thiếu nhi','Sách tranh, truyện thiếu nhi và văn học tuổi thơ.'),
  (6,'Lịch sử - Chính trị','Lịch sử thế giới, chính trị và xã hội học.'),
  (7,'Tâm lý - Triết học','Tâm lý học, triết học và tư duy phản biện.'),
  (8,'Ngoại ngữ','Giáo trình, từ điển và sách học ngoại ngữ.'),
  (9,'Khoa học','Vật lý, thiên văn, sinh học và khám phá.');

INSERT INTO `publishers` (`id`,`name`,`address`,`phone`,`email`) VALUES
  (1,'NXB Trẻ','TP. Hồ Chí Minh','02838220000','info@nxbtre.vn'),
  (2,'NXB Kim Đồng','TP. Hồ Chí Minh','02838227000','info@nxbkimdong.vn'),
  (3,'NXB Hội Nhà Văn','Hà Nội','02439430000','info@nxbhoinhavan.vn'),
  (4,'NXB Lao Động','Hà Nội','02438260000','info@nxblaodong.vn'),
  (5,'NXB Khoa học Kỹ thuật','Hà Nội','02438680000','info@nxbkhoahoc.vn'),
  (6,'NXB Thế Giới','Hà Nội','02438250000','info@nxbthegioi.vn'),
  (7,'NXB Văn Học','Hà Nội','02438220000','info@nxbvanhoc.vn'),
  (8,'NXB Tổng hợp TP.HCM','TP. Hồ Chí Minh','02838290000','info@nxbtonghop.vn');

INSERT INTO `authors` (`id`,`name`,`biography`) VALUES
  (1,'Nam Cao','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (2,'Nguyễn Nhật Ánh','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (3,'Robert C. Martin','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (4,'Dale Carnegie','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (5,'Yuval Noah Harari','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (6,'Haruki Murakami','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (9,'Stephen Hawking','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (10,'J.K. Rowling','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (11,'Napoleon Hill','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (12,'Martin Fowler','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (13,'Andrew Hunt','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (14,'Vũ Trọng Phụng','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (15,'Ngô Tất Tố','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (16,'Paulo Coelho','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (17,'Robin Sharma','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (18,'Robert Kiyosaki','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (19,'Daniel Kahneman','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (20,'Antoine de Saint-Exupéry','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (21,'Tetsuko Kuroyanagi','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (22,'Raymond Murphy','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (23,'Stephen Covey','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (24,'José Mauro de Vasconcelos','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (25,'Mario Puzo','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (26,'George S. Clason','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (27,'Fyodor Dostoevsky','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (28,'Margaret Mitchell','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (29,'David J. Lieberman','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.'),
  (30,'Andy Weir','Tác giả nổi tiếng với nhiều tác phẩm được yêu thích.');

INSERT INTO `books` (`id`,`publisher_id`,`category_id`,`isbn`,`title`,`description`,`price`,`original_price`,`page_count`,`stock_quantity`,`cover_image`,`status`,`created_at`) VALUES
  (1,5,4,'9786040000001','Clean Code - Mã sạch','Cuốn sách kinh điển về cách viết mã nguồn dễ đọc, dễ bảo trì. Clean Code trình bày các nguyên tắc, quy ước và ví dụ thực tế giúp lập trình viên nâng cao chất lượng sản phẩm phần mềm.',195000,250000,217,32,'https://covers.openlibrary.org/b/id/8065615-L.jpg','active','2025-02-10 08:00:00.000'),
  (2,5,4,'9786040000002','The Pragmatic Programmer','Hành trình từ lập trình viên tập sự đến chuyên gia: tư duy thực dụng, kỹ năng giao tiếp, kiểm thử và thiết kế hệ thống bền vững.',270000,320000,254,18,'https://covers.openlibrary.org/b/id/10143650-L.jpg','active','2025-03-05 08:00:00.000'),
  (3,5,4,'9786040000003','Refactoring - Cải tiến mã nguồn','Bộ kỹ thuật refactoring nổi tiếng thế giới, giúp cải thiện cấu trúc mã nguồn mà không thay đổi hành vi bên ngoài.',299000,350000,291,12,'https://covers.openlibrary.org/b/id/7087623-L.jpg','active','2025-04-18 08:00:00.000'),
  (4,7,1,'9786040000004','Chí Phèo','Tác phẩm hiện thực xuất sắc về bi kịch của người nông dân bị tha hóa trong xã hội phong kiến, nửa thực dân.',52000,65000,328,60,'https://covers.openlibrary.org/b/id/8484392-L.jpg','active','2025-01-12 08:00:00.000'),
  (5,7,1,'9786040000005','Số đỏ','Tiểu thuyết trào phúng bậc nhất Việt Nam, phơi bày xã hội thượng lưu giả tạo thời kỳ Âu hóa.',62000,78000,365,45,'https://covers.openlibrary.org/b/id/307962-L.jpg','active','2025-01-20 08:00:00.000'),
  (6,7,1,'9786040000006','Tắt đèn','Bức tranh hiện thực về cuộc sống người nông dân Việt Nam trước Cách mạng tháng Tám qua nhân vật chị Dậu.',58000,72000,402,50,'https://picsum.photos/seed/webybook-6/400/600','active','2025-02-01 08:00:00.000'),
  (7,1,1,'9786040000007','Mắt biếc','Câu chuyện tình yêu trong trẻo và day dứt của Ngạn dành cho Hà Lan, gắn với miền quê và tuổi học trò.',88000,110000,439,75,'https://covers.openlibrary.org/b/id/13258074-L.jpg','active','2025-03-15 08:00:00.000'),
  (8,1,5,'9786040000008','Cho tôi xin một vé đi tuổi thơ','Vé quay về tuổi thơ qua lăng kính hồn nhiên của cậu bé Mùi, dành cho cả trẻ em và người lớn.',76000,95000,476,68,'https://covers.openlibrary.org/b/id/8967534-L.jpg','active','2025-03-22 08:00:00.000'),
  (9,1,5,'9786040000009','Tôi thấy hoa vàng trên cỏ xanh','Tuổi thơ nghèo khó nhưng đầy yêu thương của Thiều và Tường dưới ngòi bút trong trẻo của Nguyễn Nhật Ánh.',96000,120000,513,55,'https://covers.openlibrary.org/b/id/13860354-L.jpg','active','2025-04-02 08:00:00.000'),
  (10,1,3,'9786040000010','Đắc Nhân Tâm','Nghệ thuật ứng xử, giao tiếp và xây dựng quan hệ tốt đẹp với mọi người xung quanh.',69000,86000,550,90,'https://covers.openlibrary.org/b/id/13314878-L.jpg','active','2025-01-05 08:00:00.000'),
  (11,4,1,'9786040000011','Nhà giả kim','Hành trình theo đuổi ước mơ của cậu bé chăn cừu Santiago, một câu chuyện truyền cảm hứng về vận mệnh.',63000,79000,587,80,'https://covers.openlibrary.org/b/id/12634885-L.jpg','active','2025-02-18 08:00:00.000'),
  (12,6,6,'9786040000012','Sapiens - Lược sử loài người','Hành trình tiến hóa của Homo sapiens từ thời kỳ đồ đá đến cách mạng khoa học và xã hội hiện đại.',239000,299000,204,40,'https://covers.openlibrary.org/b/id/8634250-L.jpg','active','2025-05-06 08:00:00.000'),
  (13,6,6,'9786040000013','Homo Deus - Lược sử tương lai','Những dự báo táo bạo về tương lai của loài người khi công nghệ, dữ liệu và trí tuệ nhân tạo thay đổi mọi thứ.',256000,320000,241,26,'https://covers.openlibrary.org/b/id/14060659-L.jpg','active','2025-05-20 08:00:00.000'),
  (14,3,1,'9786040000014','Rừng Na Uy','Câu chuyện tình yêu, mất mát và trưởng thành của Toru Watanabe trong bối cảnh Nhật Bản thập niên 1960.',120000,150000,278,34,'https://covers.openlibrary.org/b/id/2237620-L.jpg','active','2025-06-01 08:00:00.000'),
  (15,3,1,'9786040000015','Kafka bên bờ biển','Tác phẩm siêu thực đan xen hai hành trình song song, nơi số phận, giấc mơ và hiện thực hòa quyện.',144000,180000,315,22,'https://covers.openlibrary.org/b/id/4982600-L.jpg','active','2025-06-15 08:00:00.000'),
  (16,4,2,'9786040000016','Nhà lãnh đạo không chức danh','Nghệ thuật tạo ảnh hưởng và dẫn dắt từ vị trí của mình, dù bạn có chức danh hay không.',96000,120000,352,48,'https://covers.openlibrary.org/b/id/6675890-L.jpg','active','2025-04-25 08:00:00.000'),
  (17,4,2,'9786040000017','Nghĩ giàu và làm giàu','13 nguyên tắc tư duy của những người thành công, cuốn sách kinh điển về phát triển sự nghiệp và tài chính.',104000,130000,389,42,'https://covers.openlibrary.org/b/id/14542536-L.jpg','active','2025-02-28 08:00:00.000'),
  (18,1,2,'9786040000018','Dạy con làm giàu','Bài học về tiền bạc, tài sản và tư duy tài chính mà người cha giàu dạy con qua những câu chuyện gần gũi.',112000,140000,426,52,'https://covers.openlibrary.org/b/id/8315603-L.jpg','active','2025-03-10 08:00:00.000'),
  (19,6,7,'9786040000019','Tư duy nhanh và chậm','Khám phá hai hệ thống tư duy chi phối quyết định của con người và những thiên kiến nhận thức thường gặp.',200000,250000,463,30,'https://covers.openlibrary.org/b/id/13290711-L.jpg','active','2025-05-12 08:00:00.000'),
  (20,6,9,'9786040000020','Lược sử thời gian','Từ vụ nổ lớn đến hố đen: hành trình khám phá vũ trụ được trình bày dễ hiểu bởi Stephen Hawking.',168000,210000,500,28,'https://covers.openlibrary.org/b/id/10432365-L.jpg','active','2025-06-20 08:00:00.000'),
  (21,1,5,'9786040000021','Harry Potter và Hòn đá phù thủy','Khởi đầu series phép thuật huyền thoại: cậu bé Harry Potter bước vào thế giới phù thủy và những cuộc phiêu lưu kỳ diệu.',144000,180000,537,64,'https://covers.openlibrary.org/b/id/15155833-L.jpg','active','2025-01-25 08:00:00.000'),
  (22,1,5,'9786040000022','Hoàng tử bé','Câu chuyện triết lý sâu sắc về tình yêu, trách nhiệm và ý nghĩa cuộc sống qua lăng kính của một hoàng tử nhỏ.',72000,90000,574,88,'https://covers.openlibrary.org/b/id/10708272-L.jpg','active','2025-02-05 08:00:00.000'),
  (23,2,5,'9786040000023','Totto-chan bên cửa sổ','Hồi ký tuổi thơ cảm động về ngôi trường Tomoe và triết lý giáo dục tôn trọng trẻ em.',88000,110000,191,46,'https://covers.openlibrary.org/b/id/1043590-L.jpg','active','2025-04-12 08:00:00.000'),
  (24,8,8,'9786040000024','English Grammar in Use','Giáo trình ngữ pháp tiếng Anh bán chạy nhất thế giới, phù hợp cho người học tự tin giao tiếp và thi cử.',176000,220000,228,38,'https://covers.openlibrary.org/b/id/8454904-L.jpg','active','2025-03-28 08:00:00.000'),
  (25,1,3,'9786040000025','7 thói quen của người thành đạt','Bảy thói quen nền tảng giúp xây dựng hiệu quả cá nhân và lãnh đạo bản thân một cách bền vững.',128000,160000,265,44,'https://covers.openlibrary.org/b/id/10079937-L.jpg','active','2025-05-02 08:00:00.000'),
  (26,1,5,'9786040000026','Cây cam ngọt của tôi','Câu chuyện về cậu bé Zezé và cây cam ngọt trong khu vườn, một tác phẩm lay động về tuổi thơ và tình yêu thương.',104000,130000,302,0,'https://covers.openlibrary.org/b/id/10413035-L.jpg','active','2025-06-25 08:00:00.000'),
  (27,3,1,'9786040000027','Bố già','Tiểu thuyết kinh điển về gia đình Corleone, quyền lực, lòng trung thành và thế giới tội phạm.',144000,180000,339,36,'https://covers.openlibrary.org/b/id/6507069-L.jpg','active','2025-07-01 08:00:00.000'),
  (28,4,2,'9786040000028','Người giàu có nhất thành Babylon','Những nguyên tắc quản lý tài chính cá nhân và làm giàu được truyền tải qua các câu chuyện ở Babylon cổ đại.',76000,95000,376,58,'https://covers.openlibrary.org/b/id/10491331-L.jpg','active','2025-07-03 08:00:00.000'),
  (29,7,1,'9786040000029','Tội ác và hình phạt','Tác phẩm kinh điển đi sâu vào mặc cảm tội lỗi, sự giằng xé tâm lý và hành trình chuộc lỗi của con người.',124000,155000,413,30,'https://covers.openlibrary.org/b/id/15183762-L.jpg','active','2025-07-05 08:00:00.000'),
  (30,3,1,'9786040000030','Cuốn theo chiều gió','Tiểu thuyết lịch sử và lãng mạn xoay quanh Scarlett O’Hara trong những biến động của miền Nam nước Mỹ.',152000,190000,450,28,'https://covers.openlibrary.org/b/id/14817133-L.jpg','active','2025-07-07 08:00:00.000'),
  (31,6,7,'9786040000031','Đọc vị bất kỳ ai','Những phương pháp quan sát và phân tích hành vi giúp hiểu rõ hơn suy nghĩ, động cơ và tính cách của người khác.',96000,120000,487,42,'https://covers.openlibrary.org/b/id/743584-L.jpg','active','2025-07-09 08:00:00.000'),
  (32,6,9,'9786040000032','Dự án Hail Mary','Cuộc phiêu lưu khoa học viễn tưởng nghẹt thở của một phi hành gia trong nhiệm vụ giải cứu Trái Đất.',140000,175000,524,35,'https://covers.openlibrary.org/b/id/11200092-L.jpg','active','2025-07-11 08:00:00.000');

INSERT INTO `book_authors` (`book_id`,`author_id`) VALUES
  (1,3),
  (2,13),
  (3,12),
  (4,1),
  (5,14),
  (6,15),
  (7,2),
  (8,2),
  (9,2),
  (10,4),
  (11,16),
  (12,5),
  (13,5),
  (14,6),
  (15,6),
  (16,17),
  (17,11),
  (18,18),
  (19,19),
  (20,9),
  (21,10),
  (22,20),
  (23,21),
  (24,22),
  (25,23),
  (26,24),
  (27,25),
  (28,26),
  (29,27),
  (30,28),
  (31,29),
  (32,30);

INSERT INTO `shipping_methods` (`id`,`name`,`description`,`shipping_fee`,`estimated_days`,`status`) VALUES
  (1,'Giao hàng tiêu chuẩn','Nhận hàng trong 3 - 5 ngày làm việc',20000,5,'active'),
  (2,'Giao hàng nhanh','Nhận hàng trong 1 - 2 ngày làm việc',30000,2,'active');

INSERT INTO `vouchers` (`id`,`code`,`name`,`description`,`discount_type`,`discount_value`,`minimum_order_amount`,`maximum_discount`,`usage_limit`,`used_count`,`start_date`,`end_date`,`status`) VALUES
  (1,'WELCOME10','Chào mừng bạn mới','Giảm 10% cho đơn hàng đầu tiên, tối đa 50.000 ₫','percentage',10,100000,50000,200,12,'2026-01-01 00:00:00','2026-12-31 23:59:59','active'),
  (2,'FREESHIP30','Miễn phí vận chuyển','Giảm 30.000 ₫ phí vận chuyển cho đơn từ 200.000 ₫','fixed',30000,200000,NULL,300,45,'2026-01-01 00:00:00','2026-12-31 23:59:59','active'),
  (3,'BOOKLOVE50','Yêu sách giảm sâu','Giảm 50.000 ₫ cho đơn từ 300.000 ₫','fixed',50000,300000,NULL,150,20,'2026-01-01 00:00:00','2026-12-31 23:59:59','active'),
  (4,'SUMMER20','Ưu đãi mùa hè','Giảm 20% tối đa 100.000 ₫ cho đơn từ 150.000 ₫','percentage',20,150000,100000,100,86,'2026-05-01 00:00:00','2026-08-31 23:59:59','active'),
  (5,'TET2026','Ưu đãi Tết 2026','Giảm 15% tối đa 80.000 ₫ cho đơn từ 250.000 ₫','percentage',15,250000,80000,100,0,'2026-12-15 00:00:00','2027-02-20 23:59:59','active'),
  (6,'OLD2025','Chương trình năm 2025','Voucher đã kết thúc','fixed',20000,100000,NULL,100,100,'2025-01-01 00:00:00','2025-12-31 23:59:59','inactive');

INSERT INTO `orders` (`id`,`user_id`,`shipping_method_id`,`voucher_id`,`recipient_name`,`recipient_phone`,`shipping_address`,`shipping_ward`,`shipping_district`,`shipping_city`,`subtotal`,`discount_amount`,`shipping_fee`,`total_amount`,`status`,`order_status`,`payment_status`,`created_at`) VALUES
  (1,3,1,1,'Trần Thị Thu Hằng','0987654321','78 Trần Phú','Phường Hải Châu','Quận Hải Châu','Đà Nẵng',192000,0,20000,212000,'pending','pending','unpaid','2026-11-02 16:10:00'),
  (2,3,1,2,'Trần Thị Thu Hằng','0987654321','78 Trần Phú','Phường Hải Châu','Quận Hải Châu','Đà Nẵng',221000,30000,20000,211000,'delivered','delivered','paid','2026-11-01 21:30:00'),
  (3,2,2,NULL,'Nguyễn Văn An','0912345678','12 Nguyễn Huệ','Phường Sài Gòn','Quận 1','TP. Hồ Chí Minh',465000,0,30000,495000,'delivered','delivered','paid','2026-10-28 17:05:00'),
  (4,2,1,3,'Nguyễn Văn An','0912345678','12 Nguyễn Huệ','Phường Sài Gòn','Quận 1','TP. Hồ Chí Minh',495000,50000,20000,465000,'rejected','rejected','refunded','2026-10-05 18:45:00'),
  (5,3,1,NULL,'Trần Thị Thu Hằng','0987654321','78 Trần Phú','Phường Hải Châu','Quận Hải Châu','Đà Nẵng',206000,0,20000,226000,'delivered','delivered','paid','2026-09-22 15:00:00'),
  (6,2,2,NULL,'Nguyễn Văn An','0912345678','12 Nguyễn Huệ','Phường Sài Gòn','Quận 1','TP. Hồ Chí Minh',173000,0,30000,203000,'cancelled','cancelled','cancelled','2026-09-12 16:20:00');

INSERT INTO `order_items` (`order_id`,`book_id`,`quantity`,`unit_price`,`subtotal`) VALUES
  (1,4,2,52000,104000),
  (1,7,1,88000,88000),
  (2,9,1,96000,96000),
  (2,11,1,63000,63000),
  (2,5,1,62000,62000),
  (3,1,1,195000,195000),
  (3,2,1,270000,270000),
  (4,12,1,239000,239000),
  (4,13,1,256000,256000),
  (5,8,1,76000,76000),
  (5,22,1,72000,72000),
  (5,6,1,58000,58000),
  (6,10,1,69000,69000),
  (6,17,1,104000,104000);

INSERT INTO `payments` (`order_id`,`payment_method`,`transaction_code`,`amount`,`payment_status`,`paid_at`,`created_at`) VALUES
  (1,'COD',NULL,212000,'pending',NULL,'2026-11-02 16:10:00'),
  (2,'COD',NULL,211000,'paid','2026-11-01 21:30:00','2026-11-01 21:30:00'),
  (3,'VNPAY','VNPAY-0003',495000,'paid','2026-10-28 17:05:00','2026-10-28 17:05:00'),
  (4,'VNPAY','VNPAY-0004',465000,'refunded',NULL,'2026-10-05 18:45:00'),
  (5,'COD',NULL,226000,'paid','2026-09-22 15:00:00','2026-09-22 15:00:00'),
  (6,'COD',NULL,203000,'cancelled',NULL,'2026-09-12 16:20:00');

INSERT INTO `order_status_history` (`order_id`,`old_status`,`new_status`,`changed_by`,`note`,`created_at`) VALUES
  (1,NULL,'pending',NULL,'Khách hàng đặt đơn','2026-11-02 16:10:00'),
  (2,NULL,'pending',NULL,'Khách hàng đặt đơn','2026-11-01 21:30:00'),
  (2,'pending','delivered',1,'Quản trị viên cập nhật trạng thái: delivered','2026-11-01 18:00:00'),
  (3,NULL,'pending',NULL,'Khách hàng đặt đơn','2026-10-28 17:05:00'),
  (3,'pending','delivered',1,'Quản trị viên cập nhật trạng thái: delivered','2026-10-28 18:00:00'),
  (4,NULL,'pending',NULL,'Khách hàng đặt đơn','2026-10-05 18:45:00'),
  (4,'pending','rejected',1,'Quản trị viên cập nhật trạng thái: rejected','2026-10-05 18:00:00'),
  (5,NULL,'pending',NULL,'Khách hàng đặt đơn','2026-09-22 15:00:00'),
  (5,'pending','delivered',1,'Quản trị viên cập nhật trạng thái: delivered','2026-09-22 18:00:00'),
  (6,NULL,'pending',NULL,'Khách hàng đặt đơn','2026-09-12 16:20:00'),
  (6,'pending','cancelled',1,'Quản trị viên cập nhật trạng thái: cancelled','2026-09-12 18:00:00');

INSERT INTO `reviews` (`user_id`,`book_id`,`order_id`,`rating`,`comment`,`status`,`created_at`) VALUES
  (3,9,2,4,'Sách hay, đóng gói cẩn thận và giao đúng hẹn. Rất đáng mua!','approved','2026-11-01 20:00:00'),
  (3,11,2,5,'Sách hay, đóng gói cẩn thận và giao đúng hẹn. Rất đáng mua!','approved','2026-11-01 20:00:00'),
  (3,5,2,5,'Sách hay, đóng gói cẩn thận và giao đúng hẹn. Rất đáng mua!','approved','2026-11-01 20:00:00'),
  (2,1,3,5,'Sách hay, đóng gói cẩn thận và giao đúng hẹn. Rất đáng mua!','approved','2026-10-28 20:00:00'),
  (2,2,3,5,'Sách hay, đóng gói cẩn thận và giao đúng hẹn. Rất đáng mua!','approved','2026-10-28 20:00:00'),
  (3,8,5,5,'Sách hay, đóng gói cẩn thận và giao đúng hẹn. Rất đáng mua!','approved','2026-09-22 20:00:00'),
  (3,22,5,5,'Sách hay, đóng gói cẩn thận và giao đúng hẹn. Rất đáng mua!','approved','2026-09-22 20:00:00'),
  (3,6,5,4,'Sách hay, đóng gói cẩn thận và giao đúng hẹn. Rất đáng mua!','approved','2026-09-22 20:00:00');

INSERT INTO `wishlists` (`id`,`user_id`,`name`) VALUES
  (1,2,'Sách yêu thích'),
  (2,2,'Muốn đọc'),
  (3,3,'Sách yêu thích');

INSERT INTO `wishlist_items` (`wishlist_id`,`book_id`) VALUES
  (1,1),(1,12),(1,21),(2,15),(2,27),(3,7),(3,9);

INSERT INTO `carts` (`id`,`user_id`,`status`) VALUES (1,3,'active');

INSERT INTO `cart_items` (`cart_id`,`book_id`,`quantity`) VALUES (1,2,1),(1,19,1);

