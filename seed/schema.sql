-- Cấu trúc dữ liệu cho bản dùng chung nhiều iPad (Supabase / Postgres).
-- Chưa được áp dụng: app hiện chạy ở chế độ thử nghiệm, lưu dữ liệu trong máy.

create table profiles (
  id uuid primary key references auth.users on delete cascade,
  full_name text not null,
  role text not null check (role in ('manager','staff'))
);

create table customers (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  type text,
  address text,
  phone text,
  email text,
  website text,
  score int check (score between 1 and 5),
  source text,
  stage text not null default 'Tiềm năng',
  assignee uuid references profiles(id),
  notes text,
  lat double precision,
  lng double precision,
  geo text,
  created_at timestamptz default now()
);

create table key_accounts (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid not null references customers(id) on delete cascade,
  full_name text, job_title text, phone text, zalo text, email text, note text
);

create table interactions (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid not null references customers(id) on delete cascade,
  kind text not null,
  body text,
  by_user uuid references profiles(id),
  lat double precision,
  lng double precision,
  created_at timestamptz default now()
);

create table tasks (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid not null references customers(id) on delete cascade,
  body text not null,
  due date not null,
  assignee uuid references profiles(id),
  done boolean default false,
  auto boolean default false
);

create or replace function is_manager() returns boolean language sql stable security definer as
$$ select exists (select 1 from profiles where id = auth.uid() and role = 'manager') $$;

alter table profiles enable row level security;
alter table customers enable row level security;
alter table key_accounts enable row level security;
alter table interactions enable row level security;
alter table tasks enable row level security;

create policy "profiles đọc" on profiles for select using (auth.uid() is not null);

-- Quản lý thấy và sửa tất cả; nhân viên chỉ thấy khách được giao cho mình.
create policy "khách: quản lý" on customers for all using (is_manager()) with check (is_manager());
create policy "khách: nhân viên xem" on customers for select using (assignee = auth.uid());
create policy "khách: nhân viên sửa" on customers for update using (assignee = auth.uid());
create policy "khách: nhân viên thêm" on customers for insert with check (assignee = auth.uid());

create policy "key account" on key_accounts for all
  using (is_manager() or exists (select 1 from customers c where c.id = customer_id and c.assignee = auth.uid()))
  with check (is_manager() or exists (select 1 from customers c where c.id = customer_id and c.assignee = auth.uid()));
create policy "tương tác" on interactions for all
  using (is_manager() or exists (select 1 from customers c where c.id = customer_id and c.assignee = auth.uid()))
  with check (is_manager() or exists (select 1 from customers c where c.id = customer_id and c.assignee = auth.uid()));
create policy "việc cần làm" on tasks for all
  using (is_manager() or exists (select 1 from customers c where c.id = customer_id and c.assignee = auth.uid()))
  with check (is_manager() or exists (select 1 from customers c where c.id = customer_id and c.assignee = auth.uid()));
