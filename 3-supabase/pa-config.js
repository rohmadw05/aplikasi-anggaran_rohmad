/* Konfigurasi penyimpanan online — paket Supabase (cocok untuk GitHub Pages, Vercel, Netlify, atau hosting statis apa pun).
   ISI 3 NILAI DI BAWAH. Ketiganya aman berada di berkas publik: kunci "publishable"/"anon" memang dirancang untuk dibuka di browser;
   yang melindungi data adalah login + kebijakan Row Level Security dari setup.sql. JANGAN PERNAH menaruh kunci "secret"/"service_role" di sini.
     url     : Supabase → Project Settings → Data API (atau tombol Connect) → Project URL, mis. https://abcdxyz.supabase.co
     anonKey : Supabase → Project Settings → API Keys → "Publishable key" (sb_publishable_…) ATAU "anon" key lama (eyJ…)
     email   : email akun pemilik (sama persis dengan yang ada di setup.sql dan Authentication → Users), huruf kecil semua
   Opsi tambahan (hapus tanda // untuk memakai): title, debounceMs (1200), pollSeconds (15) — lihat PANDUAN.md.
*/
window.PA_ONLINE = {
  mode: 'supabase',
  url: 'https://GANTI-DENGAN-ID-PROYEK.supabase.co',
  anonKey: 'GANTI-DENGAN-KUNCI-PUBLISHABLE-ATAU-ANON',
  email: 'pemilik@contoh.com'
  // , title: 'Anggaran OPD Saya'
};
