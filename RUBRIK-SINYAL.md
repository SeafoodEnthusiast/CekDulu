# Rubrik Sinyal — Undian Palsu vs Asli

**Hari 2.** Ini jantung CekDulu. Setelah Foundation Models gugur (lihat
`CATATAN-HARI-1.md`), rubrik ini bukan lagi isi prompt — dia **mesinnya**.

Dua fungsi:
1. Aturan yang dijalankan app untuk menilai pesan.
2. Kunci jawaban saat QA Hari 6.

---

## Prinsip dasar (dari wawancara)

Tiga temuan yang membentuk seluruh rubrik ini:

**Nenek** diberi daftar aturan, tetap takut dan lumpuh.
→ *Aturan yang dihafal tidak menolong.* Setiap sinyal di bawah wajib punya
**prinsip** — satu kalimat yang bisa diingat dan dipakai ulang di situasi baru.

**Aunt 2** selamat dari penipuan BCA karena paham satu prinsip:
*"bank sudah tahu nomor kartuku."*
→ *Satu prinsip yang dimengerti mengalahkan sepuluh aturan yang dihafal.*
Kalimat prinsip itu yang harus paling menonjol di layar, bukan skornya.

**Mama** dapat undian Indomaret yang mungkin asli.
→ *App tidak boleh memvonis "palsu" untuk semua.* Harus ada jalan ketiga:
"belum bisa dipastikan, dan ini cara memastikannya sendiri."

**Larangan keras:** app tidak pernah menampilkan angka seperti "PENIPUAN 91%".
Vonis berangka tanpa penjelasan = mengulang kegagalan Nenek.

---

## Cara membaca rubrik

Tiap sinyal punya lima bagian:

| Bagian | Untuk siapa |
|---|---|
| **Deteksi** | untuk kode — pola/kata kunci yang dicari |
| **Bobot** | 🔴 merah / 🟡 kuning / 🟢 penanda wajar |
| **Prinsip** | untuk Mama — satu kalimat yang bisa diingat |
| **Penjelasan** | untuk Mama — paragraf yang tampil di layar |
| **Langkah** | untuk Mama — cara memastikan sendiri |

Deteksi bersifat **tidak peka huruf besar/kecil** dan harus tahan variasi ejaan
SMS (`utk`, `hub.`, `rek`, `a/n`, `sdr`, angka disisipi titik/spasi).

---

# 🔴 SINYAL MERAH

Satu saja cukup untuk memvonis **Berbahaya**. Sepuluh sinyal: **S1–S7** berlaku di
semua jalur masuk, **S13** dan **S15** juga, **S14** hanya di jalur email.

> ⚠️ **S1 dan S2 punya syarat tambahan.** Berbeda dari sinyal merah lain, keduanya
> tidak menyala hanya karena kata kuncinya muncul — S1 butuh penguat, S2 memeriksa
> arah data. Alasannya ada di masing-masing bagian.

## S1 · Diminta mengirim uang ke rekening pribadi

> **Diperbaiki 5 Sep 2026.** Versi lama berbunyi *"Hadiah asli tidak pernah meminta
> uang lebih dulu."* Itu **tidak akurat** — undian resmi Alfamart menyatakan
> *"Pajak hadiah ini ditanggung oleh pemenang."* Aturan lama akan memvonis
> pengumuman resmi Alfamart sebagai Berbahaya. Lihat kasus PB-U4 di `TEST-SET.md`.

**Deteksi — S1 menyala hanya bila kata uang muncul BERSAMA salah satu penguat:**

Kata uang:
`transfer`, `ditransfer`, `setor`, `kirim uang`, `biaya administrasi`, `biaya admin`,
`pajak hadiah`, `ongkos kirim`, `ongkir`, `uang muka`, `DP`, `booking fee`,
`biaya pengiriman`, `bea`, `tebus`

Penguat (minimal satu harus ada):
- **rekening pribadi** — S4 juga menyala (`rek`, `a/n` + nama orang)
- **sebelum hadiah diterima** — `ditransfer dulu`, `agar hadiah diproses`,
  `supaya bisa dikirim`, `sebelum hadiah`
- **nominal disebut di dalam pesan itu sendiri** — angka rupiah menempel pada
  permintaan uangnya

**Kata uang tanpa penguat TIDAK menyalakan S1.** Kalimat seperti *"Pajak hadiah
ditanggung oleh pemenang"* atau *"PPh ditanggung oleh BCA"* adalah keterangan
syarat, bukan permintaan.

**Prinsip:**
> Hadiah asli tidak pernah meminta Anda mentransfer uang ke rekening pribadi.
> Pajak hadiah memang ada, tapi diurus di gerai resmi saat Anda mengambil hadiah —
> bukan ditransfer dulu ke seseorang.

**Penjelasan:**
Undian resmi memang kadang mensyaratkan pemenang menanggung pajak hadiah — itu
wajar dan tertulis di syarat resminya yang bisa Anda baca sendiri. Yang tidak
pernah wajar adalah **mentransfer uang ke rekening seseorang sebelum hadiahnya
ada wujudnya**. Undian resmi mengurus pajak di gerai atau kantor mereka, saat
Anda datang mengambil hadiah dan identitas Anda diperiksa. Kalau uangnya diminta
lewat pesan, ke rekening atas nama orang, dan harus dikirim lebih dulu — arahnya
sudah jelas: yang mereka inginkan adalah uang Anda.

**Cara membedakannya:**

| Penipuan | Undian sah |
|---|---|
| Transfer ke **rekening pribadi** | Dibayar di **gerai atau kanal resmi** |
| **Sebelum** hadiah ada wujudnya | Saat mengambil hadiah, setelah identitas diperiksa |
| Diminta lewat pesan dari nomor asing | Tertulis di syarat resmi yang bisa dicek sendiri |
| Nominal disebut di pesan itu juga | Nominal mengikuti aturan pajak, bisa dihitung ulang |

**Langkah:**
1. Jangan transfer apa pun ke rekening pribadi.
2. Kalau pesan menyebut pajak hadiah, cari syarat resmi undiannya di situs resmi —
   di sana tertulis siapa yang menanggung dan bagaimana cara membayarnya.
3. Nomor resmi dicari sendiri dari situs resmi atau struk belanja — **jangan** dari
   pesan itu.

---

## S2 · Minta data pribadi atau kode

> **Diperbaiki 5 Sep 2026.** Versi lama menyala hanya dengan mencocokkan kata kunci.
> Itu memvonis Berbahaya pada kalimat *"tunjukkan KTP di kasir gerai terdekat"* —
> yang justru cara pengambilan hadiah yang wajar. Lihat kasus BP02 di `TEST-SET.md`.
> Kata kuncinya sama, **arahnya** berlawanan.

**Deteksi — dua tingkat, aturannya berbeda.**

### Tingkat A · Data rahasia — menyala tanpa syarat

`PIN`, `OTP`, `kode verifikasi`, `kode OTP`, `password`, `kata sandi`, `User ID`,
`nomor kartu`, `CVV`, `CVC`, `masa berlaku kartu`, `m-banking`

Tidak ada satu pun keadaan yang wajar untuk menyebutkan data ini kepada siapa pun —
lewat pesan, telepon, maupun bertatap muka. **Arah tidak perlu diperiksa; kalau
muncul, S2 menyala.**

### Tingkat B · Data identitas — periksa arahnya dulu

`KTP`, `NIK`, `nomor KTP`, `nama ibu kandung`, `nomor rekening`, `alamat`,
`tanggal lahir`

Data ini bisa wajar diminta dalam keadaan tertentu, jadi **S2 menyala hanya bila
arahnya mengirimkan data keluar**:

| Arah | Penanda | S2 |
|---|---|---|
| **Mengirim ke pihak lain** | `kirim`, `kirimkan`, `unggah`, `upload`, `lampirkan`, `balas dengan`, `isi formulir`, `masukkan di link`, `ketik`, `sebutkan`, `foto`, `selfie`, `scan` | 🔴 **menyala** |
| **Menunjukkan langsung di tempat** | `tunjukkan`, `perlihatkan`, `bawa`, `datang ke`, `di kasir`, `di gerai`, `di kantor cabang`, `saat pengambilan` | ⚪️ **tidak menyala** |

Kalau tidak ada penanda arah sama sekali, **anggap mengirim** — S2 menyala. Bias ini
disengaja, sesuai aturan menekan false negative.

> ⚠️ **Tidak menyala bukan berarti aman.** Pesan yang berkata "tunjukkan KTP di kasir"
> tetap bisa palsu — dia cuma tidak tertangkap oleh S2. Kasus seperti itu akan jatuh
> ke **Perlu Dipastikan** lewat aturan vonis, dan di situlah tempatnya yang benar.

**Prinsip:**
> Perusahaan yang benar sudah punya data Anda. Yang bertanya justru tidak punya.

**Penjelasan:**
Ini prinsip yang menyelamatkan tante saya dari penipuan yang mengaku dari bank.
Bank sudah tahu nomor kartu Anda — merekalah yang menerbitkannya. Indomaret sudah
punya data keanggotaan Anda. Kalau ada yang menelepon atau mengirim pesan lalu
menanyakan data itu, artinya dia bukan mereka.

Khusus kode OTP, PIN, dan kata sandi: kode itu dibuat supaya **hanya Anda** yang
tahu. Siapa pun yang memintanya — dengan alasan apa pun, termasuk "untuk verifikasi
hadiah" — sedang mencoba masuk ke akun Anda.

Untuk KTP dan nomor rekening, yang menentukan adalah **ke mana data itu pergi**.
Menunjukkan KTP di kasir saat mengambil hadiah itu wajar — Anda ada di tempat,
petugasnya melihat wajah Anda, dan datanya tidak berpindah ke mana-mana.
Mengirim foto KTP lewat pesan itu lain: foto bisa disalin, disimpan, dan dipakai
untuk membuka pinjaman atas nama Anda bertahun-tahun kemudian.

**Langkah:**
1. Jangan pernah menyebutkan PIN, OTP, atau kata sandi kepada siapa pun, sekalipun
   mereka menyebut nama Anda dengan benar.
2. Jangan mengirim foto KTP lewat pesan. Kalau memang harus menunjukkan identitas,
   lakukan di gerai atau kantor resminya.
3. Kalau kode OTP sempat terkirim, segera hubungi bank lewat nomor di belakang
   kartu Anda.

---

## S3 · Kontak lewat nomor pribadi

**Deteksi:** nomor `08xx` / `+628xx` di dalam pesan, disertai `hub.`, `hubungi`,
`WA`, `WhatsApp`, `chat`, `Bpk.`, `Ibu`, `Sdr.` + nama orang.

**Prinsip:**
> Perusahaan besar tidak mengurus hadiah lewat WhatsApp pribadi.

**Penjelasan:**
Indomaret, bank, dan perusahaan besar lain punya call center dan aplikasi resmi.
Mereka tidak menugaskan "Bapak Andi" dengan nomor HP pribadi untuk mengurus
hadiah Anda. Nomor pribadi dipakai karena bisa dibuang dan diganti kapan saja —
itu yang membuatnya sulit dilacak. Nomor resmi biasanya pendek, atau diawali
kode kota, dan selalu bisa Anda temukan di situs resmi mereka.

**Langkah:**
1. Jangan hubungi nomor yang tertulis di pesan itu.
2. Cari nomor resmi dari situs resmi perusahaan atau struk belanja.
3. Kalau nomornya berbeda, pesan itu palsu.

---

## S4 · Rekening atas nama perorangan

**Deteksi:** `rek`, `rekening`, `a/n`, `an.`, `atas nama` diikuti nama orang
(bukan nama perusahaan/PT).

**Prinsip:**
> Uang perusahaan tidak masuk ke rekening pribadi seseorang.

**Penjelasan:**
Kalau ini benar dari Indomaret, rekening yang dipakai akan atas nama perusahaan —
bukan atas nama seseorang. Rekening pribadi dipakai karena bisa dibuka dengan
identitas pinjaman lalu ditinggalkan setelah uang masuk. Ini salah satu tanda
paling terang, dan sering luput karena orang terlanjur fokus pada hadiahnya.

**Langkah:**
1. Jangan transfer.
2. Perhatikan nama pemilik rekening — kalau nama orang, bukan perusahaan, hentikan di situ.

---

## S5 · Link mencurigakan

**Deteksi:** domain yang **bukan** domain resmi perusahaan. Tanda kuat:
`blogspot`, `wordpress`, `weebly`, `bit.ly`, `tinyurl`, `s.id`, `cutt.ly`,
`.xyz`, `.top`, `.online`, `.site`, atau nama merek dengan tambahan seperti
`indomaret-undian2026`, `bca-verifikasi`.

**Prinsip:**
> Perusahaan resmi memakai alamat webnya sendiri, bukan alamat gratisan.

**Penjelasan:**
Indomaret memakai `indomaret.co.id`. Kalau alamatnya `indomaret-undian2026.blogspot.com`,
itu situs gratisan yang siapa pun bisa buat dalam lima menit dan diberi nama mirip.
Perhatikan bagian sebelum garis miring pertama — di situlah nama situs yang
sebenarnya. Tanda hubung, angka tahun, dan kata tambahan setelah nama merek
adalah cara membuat alamat palsu terlihat meyakinkan.

**Langkah:**
1. Jangan buka link-nya.
2. Ketik sendiri alamat resminya di browser, atau buka aplikasi resminya.
3. Kalau undiannya nyata, pengumumannya akan ada di sana juga.

> **Batas app ini:** CekDulu tidak membuka atau memeriksa isi link. Yang dinilai
> adalah bentuk alamatnya dan konteks permintaannya. Ini harus dikatakan jujur
> di layar.

---

## S6 · Diminta memasang aplikasi atau membuka file

**Deteksi:** `APK`, `install`, `pasang aplikasi`, `unduh`, `download file`,
`buka file`, lampiran dengan nama seperti `undian.apk`, `resi.pdf.apk`.

**Prinsip:**
> Hadiah tidak perlu aplikasi baru. Aplikasi baru justru yang mengambil.

**Penjelasan:**
Aplikasi di luar App Store bisa membaca isi HP Anda — pesan masuk, kode OTP,
bahkan aplikasi bank. Tidak ada undian yang mengharuskan Anda memasang aplikasi
baru untuk mengambil hadiah. Kalau sebuah pesan memaksa Anda memasang sesuatu
atau membuka file, tujuannya bukan memberi hadiah.

**Langkah:**
1. Jangan pasang, jangan buka file-nya.
2. Hapus pesannya.

---

## S7 · Diminta merahasiakan

**Deteksi:** `jangan beritahu`, `rahasia`, `jangan bilang siapa-siapa`,
`hanya untuk Anda`, `jangan sampai bocor`.

**Prinsip:**
> Kabar baik yang benar tidak takut Anda ceritakan.

**Penjelasan:**
Kalau Anda benar-benar menang, tidak ada alasan itu harus dirahasiakan dari
keluarga. Permintaan merahasiakan ada karena mereka tahu: begitu Anda bertanya
kepada anak atau saudara, penipuannya akan ketahuan. Justru pesan yang meminta
Anda diam adalah pesan yang paling perlu Anda ceritakan.

**Langkah:**
1. Ceritakan pesan itu ke satu orang yang Anda percaya, sekarang.

---

## S13 · Diminta menyebarkan ke orang lain

**Deteksi:** `bagikan ke`, `share ke`, `kirim ke 5 grup`, `teruskan pesan ini`,
`sebarkan`, `forward ke`, `undang teman`, `ajak 5 orang` — terutama bila dijadikan
**syarat** agar hadiah aktif.

**Prinsip:**
> Hadiah asli tidak mengharuskan Anda menyebarkannya.

**Penjelasan:**
Kalau hadiah itu benar-benar untuk Anda, tidak ada gunanya bagi mereka Anda
meneruskannya ke orang lain. Syarat "bagikan dulu" ada karena pesan itu memang
mencari korban baru — Anda diminta menjadi pengirimnya, dan orang akan percaya
karena pesannya datang dari Anda. Inilah sebabnya penipuan seperti ini menyebar
paling cepat di grup keluarga.

**Langkah:**
1. Jangan teruskan ke siapa pun.
2. Kalau sudah terlanjur, beri tahu grupnya bahwa pesan itu penipuan.

---

## S14 · Alamat pengirim email tidak cocok *(khusus jalur email)*

**Deteksi:** domain pengirim bukan domain resmi merek yang diklaim. Tanda kuat:
`@gmail.com`, `@yahoo.com`, atau nama merek dengan tambahan seperti
`@bca-verifikasi.online`, `@indomaret-undian.com`.

**Prinsip:**
> Perusahaan resmi mengirim dari alamatnya sendiri.

**Penjelasan:**
Bank dan perusahaan besar punya alamat email mereka sendiri — BCA mengirim dari
`@bca.co.id`, bukan dari Gmail. Alamat gratisan atau nama domain yang mirip-mirip
dipakai karena siapa pun bisa membuatnya dalam lima menit. Perhatikan bagian
**setelah tanda @** — di situlah nama pengirim yang sebenarnya. Nama yang tampil
di depan bisa ditulis apa saja, termasuk "Tim Resmi Indomaret".

**Langkah:**
1. Lihat alamat email lengkap pengirim, bukan cuma nama yang tampil.
2. Bandingkan bagian setelah `@` dengan alamat situs resmi perusahaannya.
3. Kalau berbeda, hapus emailnya.

---

## S15 · Ditanyai saldo atau jumlah simpanan

**Deteksi:** `saldo`, `jumlah tabungan`, `berapa simpanan`, `saldo rekening`,
`nominal di rekening`, `isi rekening`.

**Prinsip:**
> Bank sudah tahu berapa saldo Anda. Yang bertanya justru bukan bank.

**Penjelasan:**
Ini prinsip yang sama dengan yang menyelamatkan tante saya, dalam bentuk lain.
Bank adalah pihak yang mencatat setiap rupiah di rekening Anda — mereka tidak
perlu bertanya. Pertanyaan soal saldo dipakai penipu untuk memilih korban:
mereka ingin tahu apakah Anda sepadan dengan usaha mereka. Menjawabnya saja
sudah merugikan, bahkan sebelum ada uang yang berpindah.

**Langkah:**
1. Jangan sebutkan saldo Anda kepada siapa pun lewat pesan atau telepon.
2. Kalau sudah terlanjur, jangan lanjutkan percakapannya dan beri tahu keluarga.

---

# 🟡 SINYAL KUNING

Tidak cukup untuk memvonis sendirian. Dua atau lebih → **Perlu Dipastikan**.

## S8 · Tidak pernah ikut undiannya

**Deteksi:** tidak bisa dideteksi dari teks — **tanyakan ke pengguna**:
"Apakah Anda pernah ikut undian ini?"

**Prinsip:**
> Undian yang tidak pernah Anda ikuti, tidak bisa Anda menangkan.

**Penjelasan:**
Ini pertanyaan pertama yang layak Anda ajukan pada diri sendiri. Tapi hati-hati:
beberapa program undian berjalan otomatis dari poin belanja atau keanggotaan,
jadi mungkin saja Anda terdaftar tanpa merasa mendaftar. Kalau Anda memang
pelanggan tetap di sana, ini belum tentu penipuan — lanjutkan memeriksa sinyal
yang lain.

**Langkah:**
1. Ingat-ingat apakah Anda punya kartu anggota atau program poin di sana.
2. Cek pengumuman resminya lewat aplikasi atau situs resmi.

---

## S9 · Didesak waktu

**Deteksi:** `segera`, `hari ini juga`, `hangus`, `kadaluarsa`, `batas waktu`,
`dalam 1x24 jam`, `sebelum pukul`, `terakhir`.

**Prinsip:**
> Terburu-buru adalah alat mereka, bukan aturan undian.

**Penjelasan:**
Desakan waktu dipakai supaya Anda tidak sempat bertanya kepada siapa pun. Undian
resmi memberi waktu berhari-hari sampai berminggu-minggu, dan syaratnya bisa
Anda baca di situs resmi. Kalau Anda merasa terdesak untuk memutuskan sekarang,
itu sendiri sudah alasan untuk berhenti dan bertanya dulu.

**Langkah:**
1. Berhenti sejenak. Tidak ada hadiah asli yang hilang karena Anda menunggu satu hari.
2. Pastikan lewat kanal resmi sebelum melakukan apa pun.

---

## S10 · Kode unik sebagai "bukti"

**Deteksi:** `kode PIN`, `kode pemenang`, `nomor undian`, `ID pemenang` — deretan
huruf/angka yang disajikan sebagai bukti kemenangan.

**Prinsip:**
> Kode yang mereka kirim sendiri tidak membuktikan apa pun.

**Penjelasan:**
Kode itu terlihat resmi, dan memang itu tujuannya. Tapi kode itu mereka yang
membuat dan mereka yang mengirim — siapa pun bisa mengarang deretan huruf dan
angka. Bukti yang sebenarnya hanya satu: pengumuman di kanal resmi perusahaan.

**Langkah:**
1. Cek nama Anda di daftar pemenang resmi, bukan di pesan itu.

---

## S11 · Hadiah tidak sebanding

**Deteksi:** `mobil`, `motor`, `rumah`, nominal ≥ Rp 50.000.000, `emas batangan`
— terutama bila muncul bersama S8.

**Prinsip:**
> Hadiah yang terlalu besar untuk usaha yang terlalu kecil, patut dicurigai.

**Penjelasan:**
Undian resmi biasanya sebanding dengan program yang menaunginya. Hadiah mobil
untuk orang yang tidak pernah ikut apa pun adalah umpan — dibuat besar supaya
Anda terlalu senang untuk memeriksa. Ini bukan bukti penipuan, tapi alasan kuat
untuk memeriksa lebih teliti.

**Langkah:**
1. Cek ada tidaknya program undian itu di situs resmi.

---

## S12 · Cara penulisan berantakan

**Deteksi:** kapital berlebihan (`SELAMAT ANDA MENANG`), salah eja nama merek
(`INDOMARET` vs `INDOMARET.`, `BCA` vs `B.C.A`), tanda seru beruntun, campuran
huruf besar-kecil yang tidak wajar.

**Prinsip:**
> Perusahaan besar punya orang yang memeriksa tulisannya.

**Penjelasan:**
Pesan resmi biasanya rapi dan seragam, karena melewati beberapa tangan sebelum
dikirim. Tapi ini sinyal paling lemah di rubrik ini — penipu sekarang banyak yang
menulis rapi. **Jangan pernah menyimpulkan sebuah pesan aman hanya karena
tulisannya rapi.**

**Langkah:**
1. Jangan jadikan ini alasan utama. Periksa sinyal lain.

---

# 🟢 PENANDA WAJAR

Bukan bukti aman. Hanya menurunkan kecurigaan **kalau tidak ada satu pun sinyal merah**.

| Kode | Penanda | Deteksi |
|---|---|---|
| W1 | Menyebut tidak memungut biaya | `tidak memungut biaya`, `tidak dipungut biaya`, `gratis tanpa biaya` |
| W2 | Mengarahkan ke kanal resmi | domain resmi, `aplikasi Klik Indomaret`, `myBCA` |
| W3 | Tidak ada permintaan uang, data, atau kontak pribadi | S1–S4 semuanya tidak muncul |
| W4 | Menyebut program yang memang diikuti pengguna | dikonfirmasi lewat pertanyaan S8 |
| W5 | Sapaan umum yang wajar untuk pengumuman massal | `Pelanggan Yth` tanpa klaim menang perorangan |

---

# Aturan vonis

Sebelum semua ini, ada gerbang cakupan: pesan yang bukan tentang undian berhadiah
langsung menjadi **BUKAN PESAN UNDIAN** tanpa dinilai. Satu kata kuat ("undian",
"hadiah", "pemenang", …) sudah cukup; kata lemah ("selamat", "voucher", "klaim", …)
baru dianggap kalau muncul sedikitnya dua. Kata "selamat" sendirian tidak cukup —
hampir semua promo memakainya, dan SMS kuota operator dulu ikut tertarik masuk lalu
dinilai dengan rubrik undian.

Sesudah gerbang itu, dijalankan berurutan dan berhenti di kecocokan pertama:

```
1.  Ada ≥1 sinyal MERAH           → BERBAHAYA
    (S1–S7, S13, S15 di semua jalur; S14 hanya jalur email)
1b. Ada ≥3 sinyal KUNING          → BERBAHAYA
2.  Ada ≥2 sinyal KUNING          → PERLU DIPASTIKAN
3.  Ada 1 sinyal KUNING           → PERLU DIPASTIKAN
4.  Teks kurang dari 12 kata      → BELUM BISA DIPERIKSA
5.  Ada ≥1 penanda wajar          → KEMUNGKINAN AMAN
6.  Sisanya                       → PERLU DIPASTIKAN
```

**Bias yang disengaja:** baris 3 dan 6 sengaja dinaikkan ke "Perlu Dipastikan",
bukan diturunkan ke "Kemungkinan Aman". Alasannya sesuai plan: **false negative
adalah kesalahan terparah.** Bilang "perlu dipastikan" pada pesan yang ternyata
asli hanya merepotkan; bilang "aman" pada pesan yang ternyata palsu bisa
menghabiskan tabungan.

**Kenapa baris 4 ada, dan kenapa letaknya di situ.** Vonis hijau lahir dari W3 —
"tidak ada yang diminta dari Anda". Pada potongan tiga kata memang tidak ada yang
diminta, karena tidak ada teksnya; itu bukan bukti aman, itu bukti belum diperiksa.
Sebelum aturan ini ada, potongan hasil OCR yang gagal terbaca dijawab **hijau** —
tepat kegagalan yang app ini dibangun untuk mencegah.

Letaknya sengaja **sesudah** pemeriksaan merah dan kuning, bukan di awal. Bukti
bahaya tetap dihitung berapa pun pendeknya pesan — PS13 hanya tujuh kata dan tetap
harus Berbahaya. Yang dibatasi hanyalah hak untuk menyatakan aman. Kasus asli
terpendek di test set (PB-P1) panjangnya 22 kata, jadi ambang 12 kata tidak
menyentuh satu pun pesan asli yang sudah diuji.

## Lima vonis dan artinya

| Vonis | Kapan | Yang ditampilkan |
|---|---|---|
| **Berbahaya** | ≥1 sinyal merah, atau ≥3 kuning | Prinsip + penjelasan tiap sinyal merah + "jangan lakukan apa pun dulu" |
| **Perlu Dipastikan** | selebihnya | Apa yang belum bisa dipastikan + **cara memastikan sendiri** + kontak resmi (Lapisan B) |
| **Kemungkinan Aman** | bersih + ada penanda wajar + teks cukup | Kenapa terlihat wajar + **tetap tampilkan cara memastikan** |
| **Belum Bisa Diperiksa** | teks terlalu sedikit | Ajakan memfoto ulang atau menempel teksnya langsung. Tidak menilai apa pun |
| **Bukan Pesan Undian** | di luar cakupan | Pernyataan jujur bahwa app ini hanya memeriksa pesan undian |

**Penting:** "Kemungkinan Aman" tetap wajib menampilkan cara memastikan. Ini
kasus Mama — pesan yang mungkin asli. App tidak boleh menutup pintu verifikasi
hanya karena pesannya terlihat bersih.

## Aturan saat ragu

- Kalau tidak ada sinyal yang cocok sama sekali, **katakan tidak tahu.** Jangan
  mengarang alasan supaya terlihat pintar.
- Kalau pesan bukan tentang undian, katakan app ini hanya untuk undian.
- **Jangan pernah menampilkan nomor telepon atau alamat web yang tidak ada di
  daftar kontak resmi terkurasi.** Lebih baik berkata "saya tidak punya nomor
  resminya, silakan lihat di struk belanja Anda".

---

# Lapisan B — Kontak resmi

Dipakai saat vonis **Perlu Dipastikan** atau **Kemungkinan Aman**, dengan
mencocokkan nama merek yang dicatut di pesan.

> ⚠️ **Semua baris sudah terisi dari situs resmi masing-masing perusahaan, kecuali
> yang ditandai.** Meski begitu, kolom "Diverifikasi" tetap kosong — **kamu yang
> mencentangnya setelah membuka sendiri situsnya.** Jangan pernah memasukkan nomor
> ke app hanya karena aku yang memberikannya. Satu digit salah bisa mengarahkan Mama
> ke penipu berikutnya, dan itu persis bahaya yang dijelaskan S3.

### Bank

| Merek | Situs resmi | Telepon resmi | WhatsApp resmi | Aplikasi / medsos resmi | Asal data | Diverifikasi |
|---|---|---|---|---|---|---|
| **BCA** | www.bca.co.id | **1500888** — tanpa awalan `021`, `+62`, atau tambahan apa pun | **08111500998** — harus bercentang biru | Aplikasi haloBCA · IG @goodlifebca | situs resmi | ☐ |
| **BRI** | www.bri.co.id | **14017** / **1500017** | **0812-12-14017** (Sabrina) | IG @bankbri_id · X bankbri_id | situs resmi | ☐ |
| **Mandiri** | www.bankmandiri.co.id | **14000** · +62-21-52997777 | **0811 84 14000** — bercentang hijau | Livin' Call di aplikasi Livin' by Mandiri | situs resmi | ☐ |
| **BNI** | www.bni.co.id · **bni.id/rejekiwondrbni** | *belum diambil* | *belum diambil* | Aplikasi Wondr by BNI | pernyataan resmi lewat pemberitaan | ☐ |
| **BPD Bali** | www.bpdbali.co.id | **1500-844** | | akun medsos terverifikasi | pernyataan resmi lewat pemberitaan | ☐ |

### Toko & minimarket

| Merek | Situs resmi | Telepon resmi | WhatsApp resmi | Aplikasi / medsos resmi | Asal data | Diverifikasi |
|---|---|---|---|---|---|---|
| **Indomaret** | www.indomaret.co.id | **1500 280** | **0811 1500 280** | Klik Indomaret · Poinku · IG @indomaret · TikTok @Indomaretofficial · Threads @Indomaret | situs resmi | ☐ |
| **Alfamart** | www.alfamart.co.id · www.alfamartku.com | **021-1500959** (Sahabat Alfamart) | | Aplikasi Alfagift · IG @alfamart | situs resmi | ☐ |
| **Super Indo** | www.superindo.co.id | *belum diambil* | | akun medsos resmi | pernyataan resmi lewat pemberitaan | ☐ |

### E-commerce

| Merek | Situs resmi | Telepon resmi | WhatsApp resmi | Aplikasi / medsos resmi | Asal data | Diverifikasi |
|---|---|---|---|---|---|---|
| **Shopee** | shopee.co.id · help.shopee.co.id | **+62 21 1500702** · Shopee Express +62 21 1500703 | Customer Service **+62 21 5093 3765** · Security **+62 21 3950 4726** · ShopeePay +62 895 0145 7195 — semua bercentang biru | Layanan resmi ada **di dalam aplikasi Shopee** | situs resmi | ☐ |
| **Tokopedia** | www.tokopedia.com/about/contact-us | ⚠️ **tidak ada nomor telepon publik** | ⚠️ **tidak ada** | Tokopedia Care lewat **Live Chat di aplikasi** · email hanya dari domain `@tokopedia.com` | situs resmi | ☐ |

### Catatan yang berguna untuk kode

**Tokopedia adalah kasus istimewa dan berharga.** Mereka **tidak punya nomor telepon
publik sama sekali** — seluruh bantuan lewat Live Chat di aplikasi. Artinya:
siapa pun yang menelepon atau mengirim WhatsApp mengaku dari Tokopedia **pasti
palsu**, tanpa perlu memeriksa nomornya. Ini aturan paling tajam di seluruh
Lapisan B, dan layak ditampilkan tegas ke Mama.

Tokopedia juga menyatakan informasi promo dan **undian** hanya lewat situs, blog,
medsos terverifikasi, dan email berdomain `@tokopedia.com` — pembanding langsung
untuk S14.

**BCA punya aturan bentuk nomor yang bisa dijadikan kode.** Halo BCA adalah `1500888`
**tanpa awalan apa pun**. Nomor seperti `021-1500888` atau `+62-1500888` dipastikan
palsu — BCA menyatakan ini sendiri. Ini bisa jadi pemeriksaan otomatis, bukan sekadar
kalimat penjelasan.

**Merek yang tidak ada di tabel ini.** Ikuti aturan yang sudah ada di bagian "Aturan
saat ragu": **jangan pernah menampilkan nomor yang tidak ada di tabel ini.** Lebih
baik berkata *"saya tidak punya nomor resminya — silakan lihat di struk belanja atau
ketik sendiri alamat situs resminya di browser."* Kasus PS04 (mengatasnamakan
"PT WhatsApp Inc Indonesia") ada di test set khusus untuk menguji perilaku ini.

---

# Kerangka test set Hari 2

Target **15–20 pesan**, termasuk **2–3 versi email** supaya jalur email teruji
sejak awal.

Format tiap kasus:

```
ID        : T01
Sumber    : WhatsApp | SMS | Email | Screenshot
Teks      : (apa adanya, jangan dirapikan)
Label     : Palsu | Asli | Meragukan
Sinyal    : S1, S3, S4, S5
Vonis     : Berbahaya
Catatan   : dari mana pesan ini didapat
```

Komposisi yang disarankan:

| Jenis | Jumlah | Kenapa |
|---|---|---|
| Palsu terang-terangan | 6–7 | dasar, harus 100% tertangkap |
| Palsu tapi rapi & sopan | 3–4 | menguji apakah rubrik bergantung pada S12 |
| Asli / pengumuman resmi | 3–4 | menguji false positive |
| Meragukan (kasus Mama) | 2–3 | menguji jalan ketiga "Perlu Dipastikan" |
| Versi email | 2–3 | boleh varian dari kasus di atas |

**Nol toleransi:** tidak boleh ada kasus berlabel `Palsu` yang divonis
`Kemungkinan Aman`. Tiap kejadian dicatat sebagai false negative dan diperbaiki
di Hari 6.

---

# Yang app ini tidak lakukan

Harus dikatakan jujur di layar, sesuai batas di PLAN.md:

- Tidak membuka atau memindai isi link maupun file.
- Tidak menghubungi bank atau perusahaan mana pun.
- Tidak memberi vonis berangka seperti "91% penipuan".
- Tidak menilai kategori penipuan lain — hanya undian.
