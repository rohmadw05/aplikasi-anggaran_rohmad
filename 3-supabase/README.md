# Pengolah Anggaran v8.2 — paket Supabase (hosting statis)

Halaman di GitHub Pages / Vercel / Netlify / hosting statis apa pun; data di database Supabase.

1. Buat proyek Supabase, buat akun pemilik (Authentication → Users → Add user), matikan *Allow new users to sign up*.
2. Jalankan `setup.sql` di SQL Editor (ganti `pemilik@contoh.com` di 4 tempat dengan email pemilik, huruf kecil).
3. Isi `pa-config.js`: `url`, `anonKey` (kunci *publishable* / *anon*, BUKAN *secret*), `email`.
4. Unggah folder ini ke hosting statis (GitHub Pages: `git push` lalu Settings → Pages → Source: GitHub Actions; Vercel: impor repositori, tanpa build).

Email pemilik tercantum di `pa-config.js` (berkas publik). Bila tidak ingin terlihat publik, gunakan repositori privat dengan Vercel.
Detail: **PANDUAN.md bagian 5**.
