-- Pengolah Anggaran — skema Supabase untuk penyimpanan online.
-- Cara pakai: Supabase → SQL Editor → New query → tempel seluruh isi berkas ini → ganti email di bawah → Run.

create table if not exists public.pengolah_data (
  id         text primary key,                 -- selalu 'main' (satu set data)
  rev        bigint      not null default 0,   -- nomor revisi, dipakai untuk deteksi konflik
  data       jsonb,                            -- seluruh data aplikasi
  updated_at timestamptz not null default now()
);

alter table public.pengolah_data enable row level security;

-- ====== GANTI 'pemilik@contoh.com' DI 4 TEMPAT (Ctrl+H / Find & Replace) DENGAN EMAIL AKUN ANDA — huruf kecil semua, sama persis dengan akun di Authentication → Users ======
-- Hanya akun dengan email ini yang boleh membaca / menulis, sehingga data tetap aman
-- walaupun pendaftaran pengguna baru lupa dimatikan. Tanpa kebijakan, peran "anon" (kunci publik) ditolak.
drop policy if exists "pemilik membaca"  on public.pengolah_data;
drop policy if exists "pemilik menambah" on public.pengolah_data;
drop policy if exists "pemilik mengubah" on public.pengolah_data;

create policy "pemilik membaca"  on public.pengolah_data for select to authenticated
  using ((auth.jwt() ->> 'email') = 'pemilik@contoh.com');
create policy "pemilik menambah" on public.pengolah_data for insert to authenticated
  with check ((auth.jwt() ->> 'email') = 'pemilik@contoh.com');
create policy "pemilik mengubah" on public.pengolah_data for update to authenticated
  using ((auth.jwt() ->> 'email') = 'pemilik@contoh.com')
  with check ((auth.jwt() ->> 'email') = 'pemilik@contoh.com');
-- (sengaja tanpa kebijakan DELETE)
