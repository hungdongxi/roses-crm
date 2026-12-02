# Roses CRM

CRM nhẹ cho cửa hàng hoa hồng ngoại thất (Bảo Lộc). Web app cài lên màn hình chính iPad (PWA), hai vai trò: quản lý và nhân viên.

## Chạy thử
Mở bằng máy chủ web trong thư mục này (không mở trực tiếp file):

    python3 -m http.server 8765

rồi vào http://localhost:8765. Trên iPad: mở bằng Safari, bấm Chia sẻ, chọn "Thêm vào Màn hình chính".

## Trạng thái bản đầu
- Có: đăng nhập thử theo vai trò, danh sách và tìm kiếm khách (93 khách mẫu ở `data/customers.json`), chi tiết khách, key account (thu gọn), lịch sử liên hệ, nhắc lịch, giai đoạn bán hàng, báo cáo cho quản lý, chỉ đường, "Gần tôi", "Đã ghé", xuất CSV.
- Dữ liệu đang lưu trong máy (`localStorage`), chưa dùng chung giữa các iPad.
- Chưa có: đăng nhập thật và dữ liệu dùng chung (cấu trúc đã soạn ở `supabase-schema.sql`), nhập Excel, tọa độ ban đầu cho 93 khách, thông báo đẩy, bản đồ tổng quan.

## Cấu trúc
- `index.html`, `style.css`, `app.js`: ứng dụng (không cần bước build).
- `sw.js`, `manifest.webmanifest`, `icons/`: cài như app và dùng khi mất mạng.
- `data/customers.json`: dữ liệu khách ban đầu.
