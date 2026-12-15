# Cara Pasang Dompet Laras (di GitHub kamu, dipakai Laras di iPhone)

Dompet Laras adalah aplikasi catatan keuangan untuk anak kos & kuliahan. Isinya:
- **1 rekening/dompet** (namanya bebas: BCA, GoPay, Dompet, dll.)
- **Pos pengeluaran anak kos**: Makan & Minum, Kos & Listrik, Transport, Kuliah & Tugas, Pulsa & Internet, Kebutuhan Harian, Laundry, Jajan & Nongkrong, Kesehatan, Hiburan & Langganan, Sosial & Hadiah, Lainnya (bisa ditambah/diubah)
- **Budget per periode** + **template anak kos otomatis** + angka **"aman dipakai per hari"**
- **Celengan** (Dana Darurat, Laptop, Liburan, …) dengan target & tenggat
- **Tagihan rutin** (kos, wifi, Spotify) + pengingat jatuh tempo
- **Laporan**: uang habis ke mana, pengeluaran harian, tren 6 periode, catatan otomatis
- Bisa dipakai **offline**, data tersimpan di HP Laras. Sinkron cloud **opsional**.

---

## A. Upload ke GitHub (± 10 menit, dari laptop)

1. Buka **github.com** → tombol **+** (kanan atas) → **New repository**.
2. **Repository name**: `Dompet-Laras` → pilih **Public** → klik **Create repository**.
3. Di halaman repo baru, klik link **uploading an existing file**.
4. Ekstrak `dompet-laras.zip`, lalu **seret isi folder `Dompet-Laras`** ke halaman upload:
   - `index.html`, `sw.js`, `manifest.webmanifest`, `config.js`
   - folder `icons` (5 file) dan folder `vendor` (1 file)
   - (`laras-setup.sql`, `logo-dompet-laras.png` dan file panduan ini **tidak wajib** diupload)
5. Pastikan di daftar upload ada `icons/...` dan `vendor/...` (ada nama foldernya), lalu klik **Commit changes**.
6. Buka **Settings** → **Pages** (menu kiri).
   **Source**: *Deploy from a branch* → **Branch**: `main` dan `/ (root)` → **Save**.
7. Tunggu 1–2 menit, refresh halaman Pages sampai muncul link:
   **https://kuliahbima.github.io/Dompet-Laras/**

> ⚠️ **Penting, update juga Bima Finance-mu.** Kedua aplikasi ada di domain yang sama (`kuliahbima.github.io`), jadi `sw.js` Bima Finance perlu diganti versi baru supaya tidak saling menghapus cache offline.
> Upload `index.html` + `sw.js` dari **update-bima.zip** ke repo **Keuangan_Bima** (jangan timpa `config.js`).

---

## B. Pasang di iPhone Laras

1. Kirim link **https://kuliahbima.github.io/Dompet-Laras/** ke Laras.
2. Laras buka link itu di **Safari** (harus Safari).
3. Ketuk tombol **Bagikan** (kotak dengan panah ke atas) → **Tambah ke Layar Utama** → **Tambah**.
4. Buka aplikasi dari ikon **Dompet Laras** (logo "L" ungu dengan koin) di layar utama.
5. Ketuk **Mulai sekarang**, lalu isi:
   - **Nama panggilan**
   - **Nama rekening/dompet** (mis. BCA atau GoPay)
   - **Saldo sekarang** (cek di m-banking)
   - **Biasanya dapat kiriman tanggal**: jadi awal periode budget. Contoh: kiriman tiap tanggal 25 → periode 25 s/d 24 bulan berikutnya.
   - **Uang bulanan** (jumlah kiriman per bulan)
   - **Biaya kos per bulan** (isi 0 kalau kos dibayar orang tua)
   - Biarkan **template anak kos** tercentang → budget langsung dibuat otomatis.
6. Selesai! 🎉

### Pembagian template budget anak kos
Dari *(uang bulanan − biaya kos)*:

| Pos | % |
|---|---|
| 🍚 Makan & Minum | 38% |
| 🛵 Transport | 8% |
| 🧋 Jajan & Nongkrong | 8% |
| 📚 Kuliah & Tugas | 7% |
| 🧴 Kebutuhan Harian | 7% |
| 📶 Pulsa & Internet | 5% |
| 👕 Laundry | 4% |
| 💊 Kesehatan | 3% |
| 🎬 Hiburan & Langganan | 3% |
| 🎁 Sosial & Hadiah | 3% |
| 🏠 Listrik/air (ditambah ke pos Kos) | 2% |
| 📦 Lainnya | 2% |
| 🐷 **Target nabung** | ± 10% (sisanya) |

Contoh: kiriman Rp2.000.000, kos Rp700.000 → makan ±Rp494.000, jajan ±Rp104.000, nabung ±Rp130.000, dst. Semua angka bisa diubah di **Budget → Atur budget**.

---

## C. Cara pakai sehari-hari (kasih tahu Laras)

- **Tiap keluar uang**: tekan tombol **+** ungu → isi nominal (bisa pakai tombol +5rb, +10rb, dst.) → pilih pos → **Catat**. Kurang dari 10 detik.
- **Kiriman masuk**: tombol **+** → tab **Masuk** → pilih *Kiriman Ortu*.
- **Nabung**: tombol **+** → tab **Celengan** → *Sisihkan ke celengan*. Uangnya tetap di rekening yang sama, tapi tidak dihitung "bisa dipakai".
- **Beranda** menunjukkan **"Aman dipakai per hari"**: patokan jajan hari ini supaya uang cukup sampai kiriman berikutnya.
- **Catat cepat**: barang yang sering dibeli muncul di Beranda, tinggal ketuk.
- **Tagihan rutin**: tekan **Bayar** saat membayar kos/wifi, pengeluarannya tercatat otomatis.
- **Saldo di aplikasi beda dengan aslinya?** Di Beranda ketuk **"Sesuaikan"**, lalu isi saldo asli dari m-banking.
- Salah catat? Ketuk transaksinya → **Edit** atau **Hapus** (bisa **Urungkan**).
- Tombol 👁 di kanan atas menyembunyikan nominal (kalau HP dilihat teman).

---

## D. (Opsional, disarankan) Sinkron & backup otomatis ke cloud

Tanpa cloud, data hanya ada di iPhone Laras. Kalau HP hilang/rusak, data ikut hilang (kecuali Laras rajin **Download backup**).
Dengan cloud, datanya juga tersimpan di Supabase. Bisa memakai **project Supabase yang sama** dengan Bima Finance.

1. **Buat tabel**: Supabase → **SQL Editor** → **New query** → tempel seluruh isi `laras-setup.sql` → **Run**.
   Harus muncul *"Success. No rows returned"*. Tabel Bima Finance tidak terpengaruh.
2. **Buat akun Laras**: **Authentication** → **Users** → **Add user** → **Create new user** →
   isi email & password Laras → centang **Auto Confirm User** → **Create user**.
   (Biarkan *Allow new users to sign up* tetap **OFF**.)
3. **Isi config.js** di repo **Dompet-Laras**: buka `config.js` → ikon ✏️ (Edit) → salin nilai
   `supabaseUrl` dan `supabaseKey` dari `config.js` **Keuangan_Bima** → jadinya:
   ```js
   window.LARAS_CONFIG = {
     supabaseUrl: 'https://xxxx.supabase.co',
     supabaseKey: 'sb_publishable_xxxx'
   };
   ```
   Perhatikan **koma** di akhir baris `supabaseUrl`. → **Commit changes**.
4. Laras buka aplikasi → **Lainnya** → **Pengaturan** → **Sinkron cloud** → masukkan email & password → **Masuk**.
   Kalau Laras sudah mencatat sebelumnya, datanya otomatis naik ke cloud.
   Kalau HP baru/kosong, datanya otomatis turun dari cloud.

> 🔒 Data Laras terpisah dari datamu (dikunci per akun). Tapi sebagai pemilik project Supabase, kamu **secara teknis bisa melihat** datanya di Table Editor. Sebaiknya Laras tahu ini.
> Jangan pernah isi kunci **secret / service_role** di config.js.

---

## E. Kalau nanti ada update aplikasi
- Upload `index.html` (dan file lain yang berubah) ke repo **Dompet-Laras**, timpa yang lama.
- **Jangan timpa `config.js`** kalau sudah diisi.
- Naikkan `VERSION` di `sw.js` (mis. `laras-v1.0.1`) supaya iPhone Laras mengambil versi terbaru.
- Laras cukup menutup lalu membuka lagi aplikasinya (kadang perlu 2×).

## F. Troubleshooting singkat
| Masalah | Solusi |
|---|---|
| Link Pages 404 | Tunggu 2–3 menit; cek Settings → Pages sudah *main / (root)* |
| Ikon di layar utama bukan logo L | Hapus ikon, buka lagi di Safari, Tambah ke Layar Utama ulang |
| "Tabel laras_state belum dibuat" | Jalankan `laras-setup.sql` (langkah D1) |
| "Izin tabel belum diberikan" | Jalankan ulang `laras-setup.sql` |
| Kolom login cloud tidak muncul | config.js belum terisi/ada koma kurang; tutup–buka aplikasi |
| Lupa password Laras | Supabase → Authentication → Users → titik tiga → *Send password recovery* atau buat ulang |
