# Roses CRM

CRM nhẹ cho cửa hàng hoa hồng ngoại thất (Bảo Lộc). Web app cài lên màn hình chính iPad (PWA), hai vai trò: quản lý và nhân viên.

## Chạy thử
Mở bằng máy chủ web trong thư mục `public` (không mở trực tiếp file):

    cd public

    python3 -m http.server 8765

rồi vào http://localhost:8765. Trên iPad: mở bằng Safari, bấm Chia sẻ, chọn "Thêm vào Màn hình chính".

## Trạng thái bản đầu
- Có: đăng nhập thử theo vai trò, danh sách và tìm kiếm khách (93 khách nạp từ `seed/customers.sql`), chi tiết khách, key account (thu gọn), lịch sử liên hệ, nhắc lịch, giai đoạn bán hàng, báo cáo cho quản lý, chỉ đường, "Gần tôi", "Đã ghé", xuất CSV.
- Hai chế độ: thử nghiệm (dữ liệu trong máy) khi `public/config.js` để trống, và dùng chung qua Supabase khi đã điền cấu hình.
- Chưa có: đăng nhập thật và dữ liệu dùng chung (xem `HUONG-DAN-CAI-DAT.md`), nhập Excel, tọa độ ban đầu cho 93 khách, thông báo đẩy, bản đồ tổng quan.

## Cấu trúc
- `public/`: phần duy nhất được triển khai (app, cấu hình, tiêu đề bảo mật `_headers`).
- `seed/`: cấu trúc dữ liệu, danh sách khách và mẫu thiết lập. Không triển khai.
- `HUONG-DAN-CAI-DAT.md`: các bước Supabase và Cloudflare.
