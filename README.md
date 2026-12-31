# GudangKu v5 (Manajemen Stok Gudang + Barcode + Supabase Sync + Login)

Paket lengkap Progressive Web App (PWA) **GudangKu v5** siap upload ke GitHub Pages.

## Isi File
- `index.html` — Aplikasi utama (Login, Dashboard, Peringatan Stok Menipis, Data Barang & Barcode, Transaksi Masuk/Keluar, Laporan Opname WA tanpa tulisan "PWA")
- `supabase-setup.sql` — Skrip SQL untuk membuat tabel `items`, `transactions`, dan aturan keamanan RLS di Supabase
- `manifest.json` — Konfigurasi Web App Manifest untuk instalasi PWA
- `sw.js` — Service Worker (`gudangku-pwa-v5`)
- `icons/` — Ikon aplikasi (PNG 192x192, PNG 512x512, SVG)

## Cara Mengaktifkan Sinkronisasi & Login Supabase
1. Buka dashboard Supabase > **SQL Editor**, lalu jalankan isi file `supabase-setup.sql`.
2. Aktifkan **Realtime** untuk tabel `items` dan `transactions` di menu **Database > Replication**.
3. Buat akun pengguna di **Authentication > Users > Add user**.
4. Buka `index.html`, lalu ganti `SUPABASE_URL` dan `SUPABASE_ANON_KEY` dengan kredensial proyek Anda (dari **Settings > API**).
5. Upload isi folder `gudangku-pwa` ke root repository GitHub dan aktifkan **GitHub Pages**.
