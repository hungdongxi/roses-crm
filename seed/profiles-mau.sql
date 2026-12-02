-- Gán vai trò cho 3 tài khoản. Thay các UUID bằng mã người dùng thật (Supabase, Authentication, Users, cột "User UID").
insert into profiles (id, full_name, role) values
  ('THAY-UUID-QUAN-LY', 'Quản lý', 'manager'),
  ('THAY-UUID-NHAN-VIEN-1', 'Nhân viên 1', 'staff'),
  ('THAY-UUID-NHAN-VIEN-2', 'Nhân viên 2', 'staff');
