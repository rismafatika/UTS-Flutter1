# PRD: Aplikasi Resep Masakan Nusantara

## 1. Ringkasan Produk
Aplikasi Resep Masakan Nusantara adalah aplikasi mobile/web untuk membantu pengguna menemukan, menyimpan, dan mempraktikkan resep masakan tradisional Indonesia berdasarkan daerah, bahan, tingkat kesulitan, dan waktu memasak.

## 2. Latar Belakang & Masalah
Masakan Nusantara sangat kaya, namun informasi resep sering tersebar, tidak terstandar, dan sulit difilter sesuai kebutuhan pengguna sehari-hari.

Masalah utama pengguna:
- Sulit menemukan resep tradisional yang sesuai bahan tersedia di rumah.
- Tidak ada panduan langkah yang konsisten dan mudah diikuti.
- Sulit membedakan resep autentik daerah tertentu.

## 3. Tujuan Produk
- Memudahkan pencarian resep Nusantara berdasarkan konteks pengguna.
- Meningkatkan keberhasilan memasak melalui instruksi langkah demi langkah yang jelas.
- Melestarikan keragaman kuliner daerah Indonesia melalui kurasi resep berkualitas.

## 4. Target Pengguna
- Pemula yang ingin belajar memasak masakan Indonesia.
- Ibu/bapak rumah tangga yang butuh inspirasi menu harian.
- Pecinta kuliner yang ingin eksplorasi resep autentik lintas daerah.

## 5. Ruang Lingkup
### In Scope (MVP)
- Registrasi/login pengguna.
- Pencarian resep berdasarkan nama, bahan, daerah, dan kategori.
- Detail resep: bahan, takaran, langkah, estimasi waktu, tingkat kesulitan, porsi.
- Favorit/simpan resep.
- Filter kebutuhan diet dasar (halal, non-pedas, vegetarian sederhana).
- Rating dan ulasan resep.

### Out of Scope (MVP)
- Fitur video pendek in-app.
- Marketplace bahan masak.
- Integrasi IoT perangkat dapur.

## 6. Nilai Utama Produk
- Konten resep khas Nusantara yang terkurasi per daerah.
- Pencarian berbasis bahan tersedia (cook from pantry).
- Pengalaman memasak yang terstruktur dan ramah pemula.

## 7. User Stories Utama
1. Sebagai pengguna, saya ingin mencari resep berdasarkan bahan yang saya punya agar bisa langsung memasak tanpa belanja tambahan.
2. Sebagai pengguna, saya ingin melihat resep berdasarkan daerah agar dapat mengeksplorasi kuliner Nusantara.
3. Sebagai pengguna, saya ingin menyimpan resep favorit agar mudah diakses kembali.
4. Sebagai pengguna, saya ingin memberi rating dan ulasan agar bisa berbagi pengalaman memasak.

## 8. Kebutuhan Fungsional
### 8.1 Autentikasi
- Pengguna dapat mendaftar dengan email/nomor HP.
- Pengguna dapat login/logout.
- Pengguna dapat reset kata sandi.

### 8.2 Manajemen Resep
- Sistem menampilkan daftar resep dengan pagination.
- Pengguna dapat membuka detail resep lengkap.
- Pengguna dapat memfilter resep berdasarkan:
  - daerah asal,
  - durasi memasak,
  - tingkat kesulitan,
  - jenis hidangan.

### 8.3 Pencarian
- Pencarian teks bebas (nama resep).
- Pencarian berdasarkan satu atau lebih bahan.
- Saran pencarian otomatis.

### 8.4 Interaksi Pengguna
- Simpan/hapus favorit.
- Beri rating (1-5).
- Tulis ulasan.

### 8.5 Admin/Kurator
- Admin dapat menambah, mengubah, dan menonaktifkan resep.
- Admin dapat moderasi ulasan.

## 9. Kebutuhan Non-Fungsional
- Performa: waktu muat halaman daftar resep < 2 detik pada koneksi 4G stabil.
- Ketersediaan: SLA 99.5% bulanan.
- Keamanan:
  - Hash password kuat.
  - Validasi input untuk mencegah injection.
  - Pembatasan rate API untuk endpoint sensitif.
- Skalabilitas: siap menangani minimal 100.000 pengguna terdaftar.

## 10. KPI Keberhasilan
- Monthly Active Users (MAU).
- Rasio pengguna yang melakukan pencarian resep per sesi.
- Save rate (persentase resep yang disimpan sebagai favorit).
- Completion rate langkah memasak (proxy dari event interaksi langkah).
- Retensi D7 dan D30.

## 11. Alur Pengguna (MVP)
1. Pengguna login/daftar.
2. Pengguna memilih metode eksplorasi:
   - cari berdasarkan nama/bahan,
   - telusuri kategori/daerah.
3. Pengguna membuka detail resep.
4. Pengguna menyimpan favorit dan/atau memberi rating setelah mencoba.

## 12. Struktur Data Tingkat Tinggi
### Entitas `User`
- user_id
- name
- email_or_phone
- password_hash
- created_at

### Entitas `Recipe`
- recipe_id
- title
- region
- description
- ingredients[]
- steps[]
- prep_time_minutes
- cook_time_minutes
- servings
- difficulty
- tags[]
- created_at

### Entitas `Review`
- review_id
- recipe_id
- user_id
- rating
- comment
- created_at

### Entitas `Favorite`
- favorite_id
- user_id
- recipe_id
- created_at

## 13. Risiko & Mitigasi
- Risiko kualitas resep tidak konsisten.
  - Mitigasi: workflow kurasi dan standard template resep.
- Risiko konten duplikat.
  - Mitigasi: deteksi kemiripan judul + bahan.
- Risiko adopsi rendah.
  - Mitigasi: onboarding berbasis preferensi pengguna (daerah, pedas/tidak, durasi).

## 14. Roadmap Rilis
### Fase 1 (MVP, 8-12 minggu)
- Autentikasi, katalog resep, detail resep, pencarian dasar, favorit, rating.

### Fase 2 (4-8 minggu setelah MVP)
- Personalisasi rekomendasi resep.
- Meal planner mingguan.
- Konten editorial (cerita asal-usul masakan).

### Fase 3
- Integrasi video tutorial.
- Fitur komunitas (tantangan masak daerah).

## 15. Kriteria Penerimaan MVP
- Pengguna dapat menemukan resep via nama dan bahan.
- Pengguna dapat melihat detail resep lengkap dan jelas.
- Pengguna dapat menyimpan favorit.
- Pengguna dapat memberi rating dan ulasan.
- Admin dapat mengelola resep tanpa perubahan database manual.
