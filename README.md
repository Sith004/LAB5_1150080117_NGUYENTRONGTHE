# BÁO CÁO THỰC HÀNH LAB 5 – AN TOÀN VÀ BẢO MẬT THÔNG TIN

**Nguyễn Trọng Thể | MSSV 1150080117**

HÀM BĂM, CHỨNG CHỈ X.509 VÀ BCRYPT

## 1. Cấu trúc bài nộp

| Thành phần | Nội dung |
|---|---|
| LAB5_HamBam/ | Project Maven, 18 lớp Java, 8 tệp .form và JAR đã build |
| SQL/ | Kịch bản CSDL, phân quyền và truy vấn kiểm tra |
| MINH_CHUNG/ | Ảnh NetBeans và kiểm thử, tệp mẫu UTF-8 và SHA-256 |
| BaoCao_Lab5_1150080117_NguyenTrongThe.docx | Báo cáo Word kèm 8 hình minh chứng |

## 2. Môi trường

Java 17, NetBeans 31, Maven và SQL Server tại 127.0.0.1:14333. Các phụ thuộc chính gồm mssql-jdbc 12.8.1.jre11, Bouncy Castle 1.78.1 và jBCrypt 0.4.

## 3. Cài đặt và chạy

1. Dùng Windows Authentication với tài khoản có quyền quản trị phù hợp để chạy SQL/01_TAO_CSDL.sql và SQL/02_TAO_TAI_KHOAN.sql. Script thứ hai dùng server login lab5_user đã được quản trị viên cấu hình.
2. Mở LAB5_HamBam trong NetBeans, chọn **Clean and Build**, rồi bấm **F6** để chạy week_05.frm_Menu.
3. Trong form SQL, dùng host 127.0.0.1, cổng 14333, database LAB5_HamBam_Recording và user lab5_user. Nhập mật khẩu đã cấu hình trên máy, rồi bấm **Test Connection**.
4. Sử dụng các chức năng từ Menu. Chạy SQL/03_KIEM_TRA.sql để đối chiếu bản ghi.

## 4. Kết quả kiểm thử

Clean & Build thành công và F6 mở đúng Menu. Ngày 12/12/2026, 35/35 ca E2E đạt PASS trên DISPLAY2 (1920 × 1080, DPI 96). Sáu ca File Hash bổ sung với tệp mẫu UTF-8 cũng đạt PASS.

| Hạng mục | PASS | Kết quả |
|---|---:|---|
| Kết nối SQL Server | 2/2 | JDBC kết nối đến LAB5_HamBam_Recording và mở lịch sử. |
| MD5 | 4/4 | Khớp hashlib cho abc, abd, chuỗi rỗng và văn bản dài. |
| SHA | 3/3 | Ba thuật toán SHA khớp hashlib cho abc, abd và tiếng Việt UTF-8. |
| File Hash | 6/6 | SHA-256 khớp certutil. Xác minh lần lượt MATCH, MISMATCH và MATCH. |
| X.509 | 4/4 | Tạo chứng chỉ LAB5-Test, lưu PEM, đối chiếu certutil và kiểm tra CN rỗng. |
| BCrypt | 8/8 | Kiểm tra salt, mật khẩu đúng/sai, độ dài, đăng ký và đăng nhập SQL. |
| Lịch sử SQL | 1/1 | Đối chiếu bản ghi mới với JTable và các bảng SQL. |
| Menu chính | 7/7 | Cả 7 nút mở đúng JFrame, Menu tiếp tục hoạt động khi đóng form con. |

Database LAB5_HamBam_Recording ghi nhận 14 bản ghi trong dbo.HashHistory, 1 tài khoản trong dbo.PasswordUsers và 1 chứng chỉ trong dbo.CertificateHistory. Tài khoản lab5_user có quyền SELECT và INSERT trên ba bảng.

Ứng dụng Java Swing có 10 lớp xử lý, 8 JFrame, 8 tệp .form và 22 sự kiện. Project tạo bằng wizard NetBeans. Các form được kéo thả trong GUI Builder rồi chuẩn hóa bằng template. Backend và thân handler được tái sử dụng từ bản LAB5 tham chiếu.
