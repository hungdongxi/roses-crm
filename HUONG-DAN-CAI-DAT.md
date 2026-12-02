# Hướng dẫn cài đặt an toàn (Supabase + Cloudflare)

Mã nguồn nằm trong repo private. Thư mục `public/` là phần duy nhất được đưa lên mạng. Thư mục `seed/` (danh sách khách, cấu trúc dữ liệu) không bao giờ được triển khai.

## 1. Supabase (dữ liệu và đăng nhập)
1. Tạo project mới. Chọn vùng gần Việt Nam (Singapore).
2. Authentication, Providers, Email: **tắt "Allow new users to sign up"** để không ai tự đăng ký được.
3. Authentication, Users, "Add user": tạo 3 tài khoản (email và mật khẩu mạnh): 1 quản lý, 2 nhân viên. Ghi lại "User UID" của từng người.
4. SQL Editor: chạy lần lượt `seed/schema.sql`, rồi `seed/profiles-mau.sql` (sau khi thay UUID), rồi `seed/customers.sql`.
5. Project Settings, API: lấy **Project URL** và khóa **anon public**. Dán vào `public/config.js`. Không bao giờ dùng hoặc dán khóa `service_role`.

## 2. Cloudflare Pages (triển khai)
1. Workers & Pages, Create, Pages, Connect to Git, chọn repo `roses-crm`, nhánh `main`.
2. Build command: để trống. Build output directory: `public`.
3. Sau khi triển khai xong sẽ có địa chỉ dạng `roses-crm.pages.dev`.

## 3. Cloudflare Access (khóa cả trang, tùy chọn nhưng nên bật)
1. Zero Trust, Access, Applications, Add, Self-hosted. Domain: địa chỉ Pages ở trên.
2. Policy: Allow, Include: Emails, nhập 3 email của quản lý và nhân viên. Phương thức đăng nhập: One-time PIN.
3. Kết quả: ai mở trang cũng phải nhập mã gửi về email được phép, rồi mới tới màn hình đăng nhập của app.

## 4. Dùng trên iPad
Mở địa chỉ Pages bằng Safari, đăng nhập, bấm Chia sẻ, chọn "Thêm vào Màn hình chính".

## Chạy thử không cần máy chủ
Để `public/config.js` trống thì app chạy chế độ thử nghiệm với dữ liệu minh họa trong máy:

    cd public && python3 -m http.server 8765
