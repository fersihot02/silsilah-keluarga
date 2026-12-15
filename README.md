# Silsilah Keluarga (web + Android)

## 1. Siapkan database (Supabase, gratis)
1. Buat proyek di supabase.com.
2. Buka **SQL Editor**, tempel isi `schema.sql`, tekan **Run**.
3. Buka **Project Settings > API**, salin **Project URL** dan **anon public key**.
4. Buka `index.html`, isi `CFG` (cari `ISI_SUPABASE_URL` dan `ISI_ANON_KEY`). Kunci anon memang boleh terlihat publik karena data dilindungi aturan akses (RLS) di `schema.sql`. Jangan pernah memakai kunci `service_role` di sini.
5. Opsional: di **Authentication > Providers > Email**, matikan "Confirm email" agar anggota keluarga bisa langsung masuk setelah daftar.

## 2. Jadikan Anda admin
Daftar lewat aplikasi dengan email Anda, lalu di SQL Editor jalankan:

    update profiles set role='admin' where email='EMAIL_ANDA';

Semua akun lain otomatis menjadi anggota: mereka hanya bisa mengajukan, dan pengajuannya tampil putus-putus sampai Anda setujui.

## 3. Pasang di internet (harus HTTPS)
Unggah folder ini ke Netlify, Cloudflare Pages, Vercel, atau GitHub Pages (semuanya punya paket gratis). Lalu di Supabase, **Authentication > URL Configuration**, isi Site URL dengan alamat situs Anda.

## 4. Pasang di Android
Buka alamat situs di Chrome, menu titik tiga, **Instal aplikasi** (atau **Tambahkan ke layar utama**). Bagikan alamat yang sama ke keluarga.
