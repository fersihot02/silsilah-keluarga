-- Jalankan di Supabase: SQL Editor > New query > Run
create table profiles(
  id uuid primary key references auth.users on delete cascade,
  email text,
  role text not null default 'member' check (role in ('admin','member'))
);
create table people(
  id uuid primary key default gen_random_uuid(),
  name text not null,
  gender text not null default 'L',
  birth text default '', death text default '', note text default '',
  parents uuid[] default '{}',
  spouse uuid,
  status text not null default 'pending' check (status in ('pending','approved')),
  submitted_by uuid default auth.uid() references auth.users on delete set null,
  created_at timestamptz default now()
);
create function is_admin() returns boolean language sql stable security definer set search_path=public as
$$ select exists(select 1 from profiles where id=auth.uid() and role='admin') $$;
create function handle_new_user() returns trigger language plpgsql security definer set search_path=public as
$$ begin insert into profiles(id,email) values(new.id,new.email); return new; end $$;
create trigger on_auth_user_created after insert on auth.users for each row execute function handle_new_user();

alter table profiles enable row level security;
alter table people enable row level security;
create policy "profil sendiri" on profiles for select to authenticated using (id=auth.uid() or is_admin());
create policy "lihat anggota" on people for select to authenticated using (status='approved' or submitted_by=auth.uid() or is_admin());
create policy "tambah/ajukan" on people for insert to authenticated with check (is_admin() or (status='pending' and submitted_by=auth.uid()));
create policy "admin ubah" on people for update to authenticated using (is_admin()) with check (is_admin());
create policy "hapus" on people for delete to authenticated using (is_admin() or (status='pending' and submitted_by=auth.uid()));
