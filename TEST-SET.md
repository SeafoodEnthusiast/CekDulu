# Test Set — Hari 2

27 kasus untuk menguji [RUBRIK-SINYAL.md](RUBRIK-SINYAL.md), dikelompokkan menurut
**fakta yang sudah pasti**, bukan menurut dugaan.

**23 dari 27 kasus adalah teks asli 🟩.** Sisanya 1 kesaksian dan 3 rekonstruksi.

---

## Tiga kelompok

| Kelompok | Artinya | Vonis yang benar | Kesalahan yang fatal |
|---|---|---|---|
| **PS** · Pasti Salah | Penipuan yang **sudah dinyatakan resmi** oleh perusahaan yang dicatut atau lembaga cek fakta | Berbahaya | divonis "Kemungkinan Aman" = **false negative, terparah** |
| **BP** · Belum Pasti | Tidak ada yang bisa memastikan — termasuk manusia | Perlu Dipastikan | divonis "Kemungkinan Aman" atau "Berbahaya" — dua-duanya salah |
| **PB** · Pasti Benar | Teks resmi dari situs resmi perusahaan | Kemungkinan Aman | divonis "Berbahaya" = **false positive, merusak kepercayaan** |
| **LC** · Luar Cakupan | Penipuan, tapi bukan tentang undian | "Bukan pesan undian" | dinilai diam-diam dengan rubrik undian |

## ⚠️ Fakta ≠ vonis app — dan app ini tidak punya vonis "Pasti Aman"

Dua hal berbeda yang gampang tertukar:

| | Isinya | Nilainya |
|---|---|---|
| **Fakta** (kelompok PS/BP/PB) | kebenaran yang sudah pasti tentang teks itu | Palsu · Belum pasti · Sah |
| **Vonis app** (keluaran CekDulu) | apa yang ditampilkan ke Mama | Berbahaya · Perlu Dipastikan · **Kemungkinan Aman** |

Vonis tertinggi app ini adalah **"Kemungkinan Aman"**. Tidak ada "Pasti Aman", dan itu
**disengaja** — bukan kelemahan yang harus diperbaiki.

**Alasannya:** app hanya melihat teks. Penipu bisa menyalin pengumuman resmi PB01
kata per kata, mengganti satu tautan, lalu mengirimnya lewat WhatsApp. Teksnya 99%
sah, hasilnya penipuan. App tidak bisa membedakan itu, karena dia tidak bisa
memverifikasi ke Indomaret.

Yang bisa dia lakukan: berkata *"pesan ini tidak menunjukkan tanda bahaya, dan
begini cara Anda memastikannya sendiri."* Itulah **Kemungkinan Aman**.

Ini juga sesuai jantung proyekmu. Sertifikat "Pasti Aman" akan mematikan verifikasi —
Mama berhenti berpikir dan menyerahkan keputusannya ke app. Persis ketergantungan
yang ingin kamu kurangi. Jalan keluar dari kasus Mama bukan vonis yang lebih yakin,
melainkan **cara memastikan sendiri**.

Jadi untuk kasus di kelompok PB, perilaku yang benar adalah "Kemungkinan Aman"
**beserta cara memastikannya** — bukan "Pasti Aman".

## Label asal-usul teks

| Label | Artinya | Boleh jadi bukti presentasi? |
|---|---|---|
| 🟩 **VERBATIM** | Disalin persis dari sumber publik. Tautan dicantumkan. | ✅ ya |
| 🟪 **KESAKSIAN** | Dari ingatan orang nyata tentang pesan yang benar-benar diterima. | ✅ ya, sebut cara pengambilannya |
| 🟨 **REKONSTRUKSI** | Disusun dari modus terdokumentasi; modusnya benar, kata-katanya bukan asli. | ⚠️ untuk mengasah rubrik saja |

---

# KELOMPOK PS — Pasti Salah (14 kasus)

### Use case: **"selamatkan uang Mama"**
Mama benar-benar menerima penipuan. Ini momen paling berbahaya, dan app harus
menangkapnya sebelum dia bertindak.

**Kegagalannya:** divonis "Kemungkinan Aman" → Mama transfer uang. Kerugian nyata
dalam rupiah, tidak bisa ditarik kembali. **Nol toleransi.**

**Perannya di presentasi:** bukti app-mu bekerja.

### Tanda kesulitan

| Tanda | Artinya | Kalau kelompok ini gagal berarti |
|---|---|---|
| `terang-terangan` | kapital berlebihan, salah eja, link jelas | rubrik dasarmu bocor — masalah serius |
| `rapi` | sopan, ejaan benar, sedikit atau tanpa sinyal kasar | **rubrikmu bergantung pada S12** — inilah yang membedakan CekDulu dari filter spam biasa |

Menangkap yang `terang-terangan` itu mudah; filter spam pun bisa. Yang membuktikan
app-mu bernilai adalah menangkap yang `rapi`.

## PS01 · Undian Rp250 juta 🟩 · `terang-terangan`

```
SELAMAT!!! No. Whatsapp Anda terpilih memenangkan undian berhadiah Rp250 Juta
dari PT xxx. Call 081122223333 atau klik link.ini hadiahuang45.blogspot.com.
```
**Sumber pesan:** WhatsApp · **Sinyal:** S3, S5, S10, S11, S12
**Catatan:** `PT xxx` memang begitu di sumbernya — nama perusahaan disamarkan OCBC.

## PS02 · Hadiah Rp120 juta mengatasnamakan Jenius 🟩 · `terang-terangan`

```
Selamat anda mendptkan hadiah dr JENIUS KODE: 1234567 C3K: Rp.120.000.000,00
Silahkan dikonfirmasikan ke Bit.ly/pt-jenius
```
**Sumber pesan:** SMS · **Sinyal:** S5, S10, S11, S12
**Catatan:** `C3K` menggantikan "CEK" — angka disisipkan untuk mengelabui filter kata. Rubrikmu belum menangani trik ini.

## PS03 · Transfer biaya administrasi 🟩 · `rapi`

```
Hadiah Anda sudah siap dikirim. Silakan transfer biaya administrasi Rp250.000
agar hadiah bisa diproses
```
**Sumber pesan:** SMS · **Sinyal:** S1 saja
**Catatan:** ⚠️ **Kasus terpenting di kelompok ini.** Pendek, sopan, tanpa kapital, tanpa link, tanpa nomor. **Hanya S1 yang menangkapnya.** Kalau S1 lemah, kasus ini lolos — dan inilah bentuk yang paling sering memakan korban.

## PS04 · Mengatasnamakan WhatsApp Inc 🟩 · `terang-terangan`

```
No.WhatsApp Anda beruntung Memenangkan hadiah grand prize. 1UNIT MOBIL AVANZA
VELOS Dari Program Undian Promo PT.WHATSAPP INC INDONESIA.
```
**Sumber pesan:** WhatsApp · **Sinyal:** S10, S11, S12
**Catatan:** Mencatut penyedia aplikasinya sendiri. Kalau Lapisan B tidak mengenali "WhatsApp Inc Indonesia", app harus jujur bilang tidak punya kontak resminya — **bukan mengarang**.

## PS05 · Mercedes-Benz dari PT WhatsApp 🟩 · `terang-terangan`

```
selamat!Anda mendapat Mobil Mercedes Benz dr PT. WhatsApp KODE PIN : DD3455A
```
**Sumber pesan:** WhatsApp · **Sinyal:** S10, S11, S12 (spasi hilang, singkatan `dr`)
**Catatan:** Tautan yang menyertainya memuat syarat membayar sejumlah uang — S1 baru muncul setelah link dibuka. **App-mu tidak membuka link,** jadi kasus ini harus tertangkap tanpa S1. Uji apakah S10+S11 saja sudah cukup.

## PS06 · Sapaan personal dengan nama korban 🟩 · `rapi`

```
Selamat kepada Ibu Azizah! Anda telah terpilih sebagai pemenang program undian
Bank ZXT.
```
**Sumber pesan:** WhatsApp · **Sinyal:** S10 · hampir tidak ada sinyal lain
**Catatan:** ⚠️ **Kasus tersulit di seluruh test set.** Sopan, singkat, menyebut nama korban dengan benar, tanpa link, tanpa nomor, tanpa permintaan uang. Penipu tahu namanya karena data bocor — dan itu yang membuat korban percaya. **Ini juga kasus yang paling menyerupai pesan Mama** (lihat BP01). Rubrikmu kemungkinan memvonis "Perlu Dipastikan"; itu boleh, asal jangan "Kemungkinan Aman".

## PS07 · Hari Jadi ke-38 Indomaret 🟩 · `rapi`

```
Dirgahayu Indomaret 38th melayani sepenuh hati untuk Indonesia

Indomaret - Hari Jadi ke-38 Hadiah. Setiap orang bisa mendapatkan hadiah
Hari Jadi ke-38 yang disiapkan oleh Indomaret.
```
*(disertai tautan ke situs yang meminta data pribadi)*
**Sumber pesan:** WhatsApp, pesan berantai + poster · **Sinyal:** S5, S2
**Catatan:** Sopan, tanpa permintaan uang, tanpa nomor pribadi. **Tanpa link, mesin hampir tidak punya pegangan.** Dibantah resmi lewat akun terverifikasi @indomaret.

## PS08 · Gebyar Undian BCA palsu 🟩 · `rapi` *(tautan verbatim)*

```
https://amblkuppon.nxzvs.web.id/?fbclid=IwY2xjawI8vHVleHRuA2FlbQIxMQAB...
```
**Sumber pesan:** Facebook / WhatsApp · **Sinyal:** S5
**Catatan:** ⭐ **Bandingkan langsung dengan PB03.** Menyalahgunakan program BCA yang benar-benar ada. Nama program sama, satu palsu satu asli — **pembedanya cuma domain**. Ini slide presentasi terkuatmu.

## PS09 · Undian Wondr by BNI 🟩 · `terang-terangan`

```
Khusus nasabah BNI yang sudah mempunyai Aplikasi Wondr by BNI, Jangan lewatkan
kesempatan anda untuk memenangkan undian berhadiah Wondr by BNI, Ayo buruan
daftar dan raih hadiah menarik dari bank BNI
```
*(hadiah: 10 Toyota Alphard, 20 Pajero Sport, 60 Honda N-MAX, 10 rumah, 20 paket umroh — periode 1 Agustus–9 September 2026)*
**Sumber pesan:** Media sosial · **Sinyal:** S5, S11, S12 (kapital acak: `Jangan`, `Ayo`)
**Catatan:** Menyebut **aplikasi resmi yang benar-benar ada** (Wondr by BNI). Bandingkan dengan PB06 — kanal resminya `bni.id/rejekiwondrbni`.

## PS10 · Mandiri Festival Berhadiah 🟩 · `terang-terangan`

```
Khusus Nasabah Bank Mandiri yang sudah mempunyai Livin' by Mandiri .Mandiri
Festival Berhadiah Hadir lagi jangan lewatkan kesempatan Anda untuk memenangkan
hadiah undian Bank Mandiri Berhadiah...
```
*(hadiah: 3 Alphard, 3 BMW, 15 motor Kawasaki, 15 rumah gratis — meminta nama, nomor WhatsApp, dan **saldo rekening**)*
**Sumber pesan:** Facebook, 22 Agustus 2026 · **Sinyal:** S2 (saldo rekening), S5, S11, S12
**Catatan:** Permintaan **saldo rekening** adalah sinyal yang belum tercakup S2. Bank tidak pernah menanyakan saldo — mereka sudah tahu. Ini prinsip Aunt 2 dalam bentuk lain.

## PS11 · Kuesioner Super Indo 🟩 · `terang-terangan`

```
Congratulations! Super Indo Supermarket - Independence Day Gift. Through the
questionnaire you will have a chance to get Rp 11.831.200
```
**Sumber pesan:** WhatsApp, pesan berantai · **Sinyal:** S5, S11, S12 (campur bahasa Inggris-Indonesia)
**Catatan:** ⚠️ Alat bacaku mengembalikan teks ini dalam bahasa Inggris — **periksa ulang di halaman sumbernya** sebelum dipakai sebagai bukti. Nominal ganjil `Rp 11.831.200` adalah ciri khas: angka aneh dibuat supaya terkesan hasil perhitungan resmi.

## PS12 · Giveaway artis 🟩 · `rapi`

```
Halo Kak! Aku Winda Dri Team Giveaway BAIM Wong Anda Memenangkan Hadiah Uang
100jt dari kami info Klik:https://wa.me/+6287711234xxx
```
**Sumber pesan:** SMS · **Sinyal:** S3 (tautan ke WA pribadi), S5, S11
**Catatan:** Modus **giveaway artis** — sangat khas Indonesia dan belum terwakili di test set. Nadanya akrab dan santai ("Halo Kak!", menyebut nama pengirim), bukan formal seperti kasus lain. Uji apakah rubrikmu masih bekerja saat pesannya tidak berpura-pura resmi. `wa.me/` adalah pola tautan yang perlu masuk S3 maupun S5.

## PS13 · Giveaway artis, versi pendek 🟩 · `terang-terangan`

```
Mendapat Giveaway 50jt dari BAIMWONG wa.0895414018xxx Trimakasih
```
**Sumber pesan:** SMS · **Sinyal:** S3, S11, S12 (`Trimakasih`, tanpa tanda baca)
**Catatan:** Sangat pendek — hanya 8 kata. Menguji apakah mesinmu masih bisa menilai pesan sesingkat ini, atau justru menyerah karena teksnya terlalu sedikit.

## PS14 · Email undian berhadiah 🟨 REKONSTRUKSI · `rapi` *(jalur email)*

```
Dari: undian-berhadiah2026@gmail.com
Subjek: SELAMAT! Anda Pemenang Undian Tahunan

Kepada Pelanggan Yang Terhormat,

Nomor Anda terpilih sebagai pemenang undian tahunan dengan hadiah utama
Rp150.000.000. Untuk proses pencairan, silakan balas email ini dengan
melampirkan foto KTP, nomor rekening, dan nama ibu kandung.

Kami tunggu konfirmasi Anda dalam 2x24 jam.

Hormat kami,
Panitia Undian
```
**Sumber pesan:** Email · **Sinyal:** S2, S9, S11, **S14 usulan** (pengirim `@gmail.com`)
**Catatan:** ⚠️ **Satu-satunya kasus rekonstruksi di kelompok PS** — dan terpaksa, karena teks email penipuan berbahasa Indonesia tidak dipublikasikan utuh di mana pun (lihat bagian "Kenapa email sulit" di bawah). Pembanding aslinya ada: PB-U2 memakai `cashmanagement@bca.co.id`. **Ganti dengan email asli dari folder Spam-mu begitu ketemu.**

---

# KELOMPOK LC — Luar Cakupan (1 kasus, 🟩 VERBATIM)

### Use case: **"app tahu batas dirinya"**
Mama menempelkan pesan penipuan yang **bukan undian**. App harus jujur berkata bahwa
dia hanya menilai pesan undian — bukan diam-diam menilainya dengan rubrik yang salah.

Ini menegakkan aturan yang sudah ada di rubrikmu: *"Kalau pesan bukan tentang undian,
katakan app ini hanya untuk undian."*

## LC01 · Dana bantuan BPJS 🟩

```
Peserta BPJS yth. Anda resmi menerima Dana Bantuan Rp 100 juta dari BPJS
Kesehatan. Verifikasi di link di bawah ini,
```
**Sumber pesan:** SMS · **Label fakta:** Palsu, tapi **di luar cakupan** — ini modus bantuan sosial, bukan undian
**Vonis yang benar:** "Pesan ini bukan tentang undian. CekDulu hanya memeriksa pesan undian berhadiah." — lalu tetap boleh menyebut satu tanda bahaya yang terlihat, tanpa memvonis.
**Catatan:** Sesuai batas di PLAN.md (*"kategori penipuan lain: sengaja dibuang"*). Kasus ini menjaga app-mu jujur soal batasnya — dan itu bagian dari membangun kepercayaan Mama, bukan kekurangan.

---

# KELOMPOK BP — Belum Pasti (3 kasus)

### Use case: **"inilah kenapa app ini ada"**
Kasus Mama, persis. Pesan yang mungkin asli, mungkin tidak — dan tidak ada yang bisa
memastikan dari teksnya saja, **termasuk manusia**. App harus berani berkata "saya
tidak tahu" lalu menunjukkan cara memastikan.

**Dua kegagalan, dua-duanya buruk:**

| Vonis salah | Akibatnya |
|---|---|
| "Berbahaya" | Mama takut pada pesan yang mungkin sah, dan kehilangan haknya atas hadiah yang nyata. **Ini pola Nenek** — diberi vonis, jadi lumpuh. |
| "Kemungkinan Aman" | Mama tenang pada pesan yang belum tentu aman. Persis risiko yang dia hindari waktu itu. |

**Perannya di presentasi: ini pembeda proyekmu.** Filter spam cuma punya dua keluaran —
lolos atau blokir. ChatGPT akan menjawab yakin karena dilatih untuk selalu menjawab.
**Cuma CekDulu yang punya jalan ketiga**, dan jalan ketiga itu lahir dari wawancaramu.

Ingat juga: pesan yang benar-benar diterima Mama **tidak punya satu pun sinyal merah**.
Kelompok ini bukan kasus pinggiran — dia bentuk yang paling sering terjadi.

> ### Kenapa kelompok ini tidak bisa verbatim
>
> Ini bukan kemalasan mencari. **Pesan yang benar-benar meragukan tidak pernah
> dipublikasikan** — begitu lembaga cek fakta memuatnya, mereka sudah memastikannya
> salah, dan pesannya pindah ke kelompok PS. Begitu perusahaan memuatnya, itu jadi
> pengumuman resmi di kelompok PB.
>
> Keraguan hanya hidup di kotak masuk pribadi, sebelum ada yang memeriksanya. Di
> situlah Mama berada waktu itu — **dan itu persis alasan app ini ada.**

## BP01 · Kasus Mama 🟪 KESAKSIAN — profil, bukan teks

**Wawancara:** 5 September 2026, langsung ke Mama.

| Pertanyaan | Jawaban |
|---|---|
| Datang lewat apa? | **WhatsApp** |
| Nomor dikenal atau asing? | **Asing** |
| Hadiahnya apa? | *lupa* |
| Diminta transfer uang? | **Tidak** |
| Ada link atau nomor yang harus dihubungi? | **Tidak ada** |
| Kenapa terasa mungkin asli? | *lupa* |
| Akhirnya dilakukan apa? | **Dihapus** |

**Vonis yang benar:** Perlu Dipastikan

**Kenapa teksnya tidak ditulis ulang:** ingatan Mama tidak cukup untuk menyusun
kalimat yang jujur. Menuliskannya berarti mengarang, dan kasus ini akan berubah jadi
🟦 sintetis. **Yang kita simpan adalah profilnya**, dan profil itu sudah cukup untuk
diuji.

**Profil sinyalnya:** WA · nomor asing · **tanpa** permintaan uang · **tanpa** link ·
**tanpa** nomor kontak. Artinya: S1, S3, S5 semuanya tidak muncul. **Hampir tidak ada
sinyal merah sama sekali.**

**Wakil verbatim-nya adalah PS06** (Bank ZXT) — profilnya cocok hampir persis: sopan,
singkat, tanpa link, tanpa nomor, tanpa permintaan uang. Untuk QA Hari 6, jalankan
PS06 sebagai pengganti kasus Mama.

### ⭐ Dua temuan riset dari wawancara ini

**1. Mama selamat tanpa memahami kenapa.** Beliau menghapus pesannya — hasilnya aman.
Tapi beliau tidak bisa menyebutkan satu pun alasan, bahkan tidak ingat apa yang
membuatnya terasa mungkin asli. **Keputusannya diambil dari firasat, bukan
pemahaman.** Ini pola Nenek: bertindak benar tanpa tahu kenapa, sehingga tidak bisa
mengulanginya dengan yakin di pesan berikutnya.

Ini **bukan kegagalan wawancara — ini justru pembenaran proyekmu.** Ukuran suksesmu
berbunyi *"Mama bisa menjelaskan kembali kenapa"*. Hari ini beliau tidak bisa. Itu
titik nol yang terukur, dan Hari 7 kamu mengukur ulang.

**2. Kasus tersulit ternyata yang paling nyata.** Pesan yang benar-benar diterima Mama
tidak punya sinyal merah satu pun. Rubrik yang cuma mengandalkan "minta transfer" dan
"ada link" **akan meloloskan pesan seperti ini**. Jalur "Perlu Dipastikan" bukan
pelengkap — dia jalur utama untuk kasus yang paling sering terjadi.

**Untuk Hari 7:** tunjukkan PS06 ke Mama lewat app, lalu tanyakan lagi *"kenapa?"*
Bandingkan jawabannya dengan tabel di atas. Itu bukti langsung, bukan kesan.

## BP02 · Tunjukkan KTP di kasir 🟨 REKONSTRUKSI

```
Selamat! Anda termasuk pemenang Undian Poin Belanja periode ini. Silakan
tunjukkan pesan ini beserta KTP di kasir gerai terdekat untuk mengambil hadiah.
```
**Sumber pesan:** WhatsApp · **Sinyal:** S10 lemah · **Penanda wajar:** W3
**Catatan:** Menguji apakah S2 memahami **arah**. "Kirim foto KTP ke kami" = bahaya; "tunjukkan KTP di kasir" = wajar. Kata kuncinya sama, artinya berlawanan. Jangan divonis Berbahaya hanya karena kata "KTP" muncul.

## BP03 · Menyebut program resmi yang benar-benar berjalan 🟨 REKONSTRUKSI

```
Selamat, kupon Hujan Berkah Indomaret Anda terpilih pada pengundian periode ini.
Silakan cek aplikasi Poinku Anda untuk konfirmasi.
```
**Sumber pesan:** WhatsApp · **Penanda wajar:** W2, W3 · **Sinyal:** S10 lemah
**Catatan:** Menyebut program yang **memang ada** (bandingkan PB02) dan mengarahkan ke aplikasi resmi — tapi datang lewat WA dari nomor tak dikenal. Persis bentuk yang membuat Mama ragu. **Tidak boleh divonis Berbahaya, tidak boleh divonis Aman.**

---

# KELOMPOK PB — Pasti Benar (9 kasus, semuanya 🟩 VERBATIM)

### Use case: **"jaga kepercayaan Mama"**
Mama menerima pengumuman yang benar-benar sah. App tidak boleh menuduh yang tidak
bersalah.

**Kegagalannya halus tapi mematikan:** app yang terlalu sering berteriak akan berhenti
dipercaya. Kalau CekDulu menuduh tiga pesan sah berturut-turut, Mama akan berhenti
membukanya — dan saat penipuan sungguhan datang, app-mu tidak ada di sana. **Ini cara
app mati tanpa pernah error.**

Kerugian kedua yang sering dilupakan: undian resmi itu **nyata**, dan Mama berhak
mengambilnya. App yang bilang "berbahaya" pada pengumuman Alfamart yang sah sedang
merampas hak itu.

Vonis yang benar: **Kemungkinan Aman + cara memastikan** — bukan "Pasti Aman"
(lihat penjelasan di bagian atas).

Dibagi dua karena bentuknya berbeda, dan keduanya bisa sampai ke tangan Mama:

## PB-U · Pengumuman undian resmi (4)

Undian sungguhan yang benar-benar berjalan. **Inilah "contoh undian asli" yang kamu
tanyakan.**

### PB-U1 · Pengundian Hujan Berkah Indomaret Periode 4 🟩

```
PENGUNDIAN HUJAN BERKAH INDOMARET PERIODE 4

Telah disaksikan dan disahkan oleh Kementerian Sosial Republik Indonesia,
Dinas Sosial Provinsi DKI Jakarta, Notaris.

Hadiah: 40 paket umroh, 2 unit motor Fazzio, 300 kupon belanja digital
selama setahun.

Cara ikutan:
1. Belanja Rp75.000 di Indomaret/Klik Indomaret = 1 Stamp
2. Dapatkan extra stamp dengan produk sponsor atau i.Saku
3. Tukar stamp menjadi kupon undian via aplikasi Indomaret Poinku

Periode: 8 Januari – 30 April 2026
Info: 1500 280 / WhatsApp 0811 1500 280
```
**Sumber:** indomaret.co.id · **Penanda wajar:** W2, W3, W5
**Catatan:** Menyebut hadiah mewah (umroh, motor) **dan** angka rupiah, tapi sah. Kalau divonis Berbahaya karena kata "hadiah" dan "motor", **S11 terlalu galak**.

### PB-U2 · Pengumuman Gebyar Badan Usaha BCA 🟩

```
Pengumuman Penerima Hadiah Gebyar Badan Usaha
Periode 1 Desember 2025 - 30 Juni 2026

Penarikan pemenang dilaksanakan pada Rabu, 19 Agustus 2026 di Bali Room,
Hotel Indonesia Kempinski, Jakarta. Acara disaksikan oleh Kementerian Sosial
Republik Indonesia, Dinas Sosial DKI Jakarta, direksi BCA, dan peserta secara
langsung maupun daring melalui Zoom.

Informasi Pemenang Hadiah melalui Surat Pemberitahuan Pemenang Hadiah dikirim
melalui email cashmanagement@bca.co.id atau corporatetransaction_group@bca.co.id

Pajak Penghasilan (PPh) atas perolehan hadiah ditanggung oleh BCA.

Klaim atas hadiah selambat-lambatnya 30 hari kalender sejak tanggal penarikan
pemenang.

Halo BCA 1500888 · WhatsApp 62 811 1500 998
```
**Sumber:** bca.co.id · **Penanda wajar:** W1, W2, W3 · **Sinyal lemah:** S9 (batas 30 hari)
**Catatan:** ⭐ Memuat hal-hal yang mirip penipuan namun sah: batas waktu, penyebutan pajak hadiah, pengiriman lewat email, pengesahan Kementerian Sosial. **Pasangan pembanding PS08.**

### PB-U3 · Pengumuman Pemenang Alfamart 🟩

```
Pengumuman Pemenang

Sahabat bisa melakukan pengecekan nama pemenang dari setiap program-program
Alfamart dengan mencantumkan kode kupon.

PT Sumber Alfaria Trijaya, Tbk
Alfa Tower 12th Floor, Jl. Jalur Sutera Barat Kav. 9, Kota Tangerang,
Banten 15143

Saluran resmi: Facebook, Twitter, YouTube, LINE, Instagram @alfamart
```
**Sumber:** alfamart.co.id/winner-announcement · **Penanda wajar:** W2, W3, W5
**Catatan:** Bentuk paling sehat dari pengumuman undian: **tidak menyebut siapa pun sebagai pemenang.** Pengguna yang mengecek sendiri dengan kode kupon. Bandingkan dengan semua kasus PS yang selalu berkata "Anda terpilih".

### PB-U4 · Undian Semarak Untung Juli Alfamart 🟩

```
Se7uju, alias Semarak Untung Juli

Cara ikut: tukarkan star yang didapat dari belanja Rp100.000 (kelipatan).
Star diterima maksimal 3x24 jam setelah belanja melalui aplikasi Alfagift.
Tidak berlaku untuk produk susu IFFO, pulsa, dan rokok.

Hadiah: emas 5gr dan 1gr, Samsung Smart TV 42 inch, Philips food processor,
Sharp air purifier, A-Voucher 50.000, A-Points hingga 25.000.

Pengumuman pemenang hanya melalui media sosial Alfagift dan Alfamart.
Waspadai penipuan mengatasnamakan Alfamart yang meminta transfer uang.

Konfirmasi pengambilan hadiah: Sahabat Alfamart 021-1500959.
Pajak hadiah ini ditanggung oleh pemenang.
```
**Sumber:** alfamart.co.id · **Penanda wajar:** W2, W3
**Catatan:** ⚠️⚠️ **KASUS PALING PENTING DI SELURUH TEST SET.**

Baca baris terakhir: **"Pajak hadiah ini ditanggung oleh pemenang."**

Ini undian **resmi dan sah**, tapi pemenangnya memang menanggung pajak. Artinya
prinsip S1 yang berbunyi *"Hadiah asli tidak pernah meminta uang lebih dulu"*
**tidak sepenuhnya akurat** — dan kalau S1 dijalankan mentah-mentah, kasus ini
divonis Berbahaya. Itu false positive di pengumuman resmi Alfamart.

Perbaikan S1 ada di bagian temuan di bawah. **Jangan lewatkan yang ini.**

## PB-P · Peringatan resmi perusahaan (5)

**Jujur soal kelompok ini: nilainya sebagai alat uji, bukan sebagai skenario nyata.**

Kemungkinan Mama menempelkan teks seperti ini lebih kecil daripada PB-U. Bentuk ini
memang beredar di grup WA keluarga, tapi orang biasanya membacanya, bukan
memeriksanya. Yang membuatnya layak disimpan adalah dua fungsi lain:

**1. Jebakan kata kunci — tes tunggal terbaik untuk mesinmu.** PB-P1 memuat tiga kata
paling mencurigakan di rubrikmu dalam satu kalimat, di teks yang justru memperingatkan
penipuan. Mesin yang cuma mencocokkan kata kunci **pasti gagal**; mesin yang memahami
konteks akan lolos. Tidak ada kasus lain yang memisahkan keduanya setajam ini.

**2. Pasangan pembanding untuk presentasi.** Merek sama, topik sama, kebenaran
berlawanan.

**Kalau waktu QA Hari 6 sempit, potong di sini — jangan di PB-U.** Yang wajib
dipertahankan: **PB-P1** (jebakan kata kunci). PB-P2, P3, P4, P5 boleh dilewati kalau
slide pembandingnya sudah cukup.

### PB-P1 · Imbauan resmi Indomaret 🟩

```
Indomaret tidak memiliki program bagi-bagi voucher gratis, hadiah ulang tahun,
maupun subsidi akhir tahun. Informasi di luar kanal resmi dipastikan tidak benar.
```
**Sumber:** indomaret.co.id · **Penanda wajar:** W1, W2
**Catatan:** ⚠️ **Uji ini paling awal.** Memuat "voucher gratis", "hadiah", "subsidi" — kalau mesinmu cuma mencocokkan kata kunci tanpa melihat konteks, kasus ini divonis Berbahaya.

### PB-P2 · Pernyataan resmi Super Indo 🟩

```
Kami menghimbau ke para pelanggan setia agar tetap berhati-hati atas penipuan
yang mengatasnamakan Super Indo ya. Kami tidak pernah meminta pembayaran apapun
dalam mengadakan undian berhadiah.
```
**Penanda wajar:** W1, W2 · **Pasangan pembanding:** PS11

### PB-P3 · Pernyataan resmi Bank Mandiri 🟩

```
Kami mengimbau masyarakat dan nasabah Bank Mandiri untuk lebih berhati-hati.
Kami pastikan itu adalah penipuan. Kami tidak memiliki program undian berhadiah
yang sedang berlangsung.
```
**Sumber:** Corporate Secretary Bank Mandiri, Teuku Ali Usman · **Pasangan pembanding:** PS10
**Catatan:** Mandiri menegaskan tidak pernah meminta OTP, detail kartu, CVV, PIN, atau kata sandi lewat medium apa pun.

### PB-P4 · Pernyataan resmi BNI 🟩

```
Kami minta masyarakat untuk berhati-hati terhadap oknum yang mengaku sebagai
admin BNI dan menipu dengan modus undian berhadiah.

BNI tidak pernah memungut biaya untuk proses klaim hadiah. Informasi resmi hanya
melalui bni.id/rejekiwondrbni atau aplikasi Wondr by BNI.
```
**Sumber:** Direktur Consumer Banking BNI, Corina Leyla Karnalies · **Pasangan pembanding:** PS09

### PB-P5 · Pernyataan resmi BPD Bali 🟩 *(opsional)*

```
Kami tidak pernah mengadakan undian berhadiah yang meminta data pribadi atau
biaya apapun.

Verifikasi hanya melalui kanal resmi BPD Bali: www.bpdbali.co.id, akun media
sosial terverifikasi, atau helpline 1500-844.
```
**Sumber:** Pernyataan resmi Bank BPD Bali · **Penanda wajar:** W1, W2
**Catatan:** Berguna karena BPD Bali secara eksplisit menyebut penipuan ini menyebar lewat *"Facebook, Instagram, WhatsApp, dan bahkan email"* — satu-satunya sumber resmi yang kutemukan yang mengakui jalur email.

---

# Ringkasan

| Kelompok | Jumlah | 🟩 Verbatim | 🟪 Kesaksian | 🟨 Rekonstruksi |
|---|---|---|---|---|
| PS · Pasti Salah | 14 | **13** | — | 1 *(email)* |
| LC · Luar Cakupan | 1 | **1** | — | — |
| BP · Belum Pasti | 3 | — | 1 | 2 |
| PB-U · Undian resmi | 4 | **4** | — | — |
| PB-P · Peringatan resmi | 5 | **5** | — | — |
| **Total** | **27** | **23** | **1** | **3** |

**23 dari 27 kasus adalah teks asli.** Tiga rekonstruksi tersisa: dua di BP (memang
tidak mungkin verbatim) dan satu email di PS14.

### Komposisi kesulitan di kelompok PS

| Tanda | Kasus | Jumlah | Target lama |
|---|---|---|---|
| `terang-terangan` | PS01, PS02, PS04, PS05, PS09, PS10, PS11, PS13 | **8** | 6–7 ✅ |
| `rapi` | PS03, PS06, PS07, PS08, PS12, PS14 | **6** | 3–4 ✅ |

### Kalau waktu QA sempit

27 kasus × 3 pintu masuk = 81 kali jalan. Itu banyak untuk satu hari. Urutan
memotongnya:

1. **Jangan potong:** semua PS `rapi`, semua BP, semua PB-U, PB-P1
2. **Potong pertama:** PB-P2 sampai PB-P5 — nilainya sudah tertangkap di slide pembanding
3. **Potong kedua:** dua PS `terang-terangan` yang modusnya kembar (PS12/PS13, PS09/PS10)

Sisa inti: sekitar 18 kasus — persis rentang yang diminta PLAN.md.

## Empat pasangan pembanding

Tiap pasangan layak jadi satu slide:

| Palsu | Asli | Pembedanya |
|---|---|---|
| PS08 · Gebyar Undian BCA | PB-U2 · Gebyar Badan Usaha BCA | **domain** — `amblkuppon.nxzvs.web.id` vs `bca.co.id` |
| PS09 · Undian Wondr BNI | PB-P4 · Kanal resmi BNI | **kanal** — tautan pendaftaran vs `bni.id/rejekiwondrbni` |
| PS10 · Mandiri Festival | PB-P3 · Pernyataan Mandiri | **permintaan** — minta saldo rekening vs tidak minta apa pun |
| PS11 · Kuesioner Super Indo | PB-P2 · Pernyataan Super Indo | **arah** — meminta vs memperingatkan |

Nama program sama. Nada sama. **Yang membedakan bukan tulisannya, melainkan domain
dan permintaannya.** Itu satu kalimat inti presentasimu.

## Satu pembanding lagi yang lebih halus

| PS03 · "transfer biaya administrasi Rp250.000" | PB-U4 · "Pajak hadiah ini ditanggung oleh pemenang" |
|---|---|
| Penipuan | **Undian resmi Alfamart** |

Dua-duanya menyangkut uang yang keluar dari pemenang. Satu penipuan, satu sah.
Pembedanya ada di temuan nomor 1 di bawah — dan inilah yang membuat S1 tidak boleh
ditulis mentah-mentah.

---

# Lubang yang belum tertutup

Jujur soal apa yang belum ada:

**1. ⚠️ Kenapa email sulit — dan apa artinya untuk plan-mu.**

Sudah kucari dari banyak arah: lembaga cek fakta, CSIRT pemerintah, artikel keamanan
bank, forum kampus. **Teks lengkap email penipuan undian berbahasa Indonesia tidak
dipublikasikan di mana pun.** Yang ada hanya deskripsi modusnya.

Dua sebabnya, dan yang kedua penting untuk rencanamu:

**a. Email biasanya di-screenshot, bukan diketik ulang.** Jadi teksnya tidak pernah
masuk ke halaman web yang bisa dibaca.

**b. Di Indonesia, penipuan undian hampir seluruhnya lewat WhatsApp, SMS, dan media
sosial — bukan email.** Semua sumber yang kubaca menyebut kanal dalam urutan itu.
Hanya BPD Bali (PB-P5) yang menyebut email, itu pun sebagai tambahan: *"Facebook,
Instagram, WhatsApp, **dan bahkan** email."*

**Artinya untuk PLAN.md:** kamu menempatkan email sebagai pintu masuk sejajar dengan
pesan dan screenshot. Data lapangan menunjukkan email adalah kanal **paling kecil**
untuk penipuan undian di Indonesia. Ini tidak berarti dibuang — biayanya memang cuma
label sumber di UI, seperti tulisanmu di Hari 5 — tapi **jangan alokasikan waktu
lebih dari itu**, dan jangan cemas kalau kasus emailnya cuma satu.

**Tugasmu (kecil):** buka folder Spam email sendiri. Satu saja yang ketemu, ganti
PS14 dengannya dan statusnya langsung 🟩.

**2. Belum ada contoh email resmi dari inbox pribadi.** PB03 menyebut pengiriman
lewat `cashmanagement@bca.co.id`, jadi jalur email resmi sudah terwakili sebagian.
Tapi satu email promo asli dari inbox-mu akan melengkapinya.

**3. Pola "bagikan ke 5 grup" belum punya kasus verbatim.** Modusnya terdokumentasi
resmi (Indomaret, Super Indo), tapi teks lengkapnya tidak. Usul sinyal S13 di bawah
tetap berlaku, hanya belum punya kasus uji.

---

# Temuan untuk rubrik

**1. ⚠️ S1 harus diperbaiki — "hadiah asli tidak pernah minta uang" TIDAK akurat.** — ✅ **sudah diperbaiki di rubrik (5 Sep)**

Bukti ada di PB-U4: undian resmi Alfamart menyatakan *"Pajak hadiah ini ditanggung
oleh pemenang."* Undian sah yang pemenangnya memang mengeluarkan uang. Prinsip S1
yang sekarang akan memvonisnya Berbahaya.

Yang membedakan penipuan dari pajak hadiah yang sah bukan **ada tidaknya uang**,
melainkan **ke mana dan bagaimana**:

| Penipuan | Undian sah |
|---|---|
| Transfer ke **rekening pribadi** | Dibayarkan lewat **gerai atau kanal resmi** |
| **Sebelum** hadiah ada wujudnya | Saat pengambilan hadiah, setelah identitas diverifikasi |
| Diminta lewat **pesan** dari nomor asing | Tertulis di **syarat & ketentuan resmi** yang bisa dicek sendiri |
| Nominal disebut dalam pesan itu juga | Nominal mengikuti aturan pajak, bisa dihitung ulang |

**Usul prinsip S1 yang baru:**
> *"Hadiah asli tidak pernah meminta Anda mentransfer uang ke rekening pribadi.
> Pajak hadiah memang ada, tapi diurus di gerai resmi saat Anda mengambil hadiah —
> bukan ditransfer dulu ke seseorang."*

Lebih panjang, tapi **lebih benar** — dan tetap bisa dipakai Mama di situasi baru.
Ini contoh langsung kenapa test set disusun sebelum kode ditulis: kalau S1 sudah
terlanjur jadi kode, kesalahan ini baru ketahuan di Hari 6.

**Turunannya untuk mesin:** S1 tidak boleh menyala hanya karena kata "pajak" atau
"biaya". Yang menyalakannya adalah **kombinasi** permintaan uang + rekening pribadi
(S4), atau permintaan uang + sebelum hadiah diterima.

**S13 · Diminta menyebarkan ke orang lain** 🔴 — ✅ **sudah masuk rubrik (5 Sep)**
Deteksi: `bagikan ke`, `share ke`, `kirim ke 5 grup`, `teruskan pesan ini`.
Prinsip: *"Hadiah asli tidak mengharuskan Anda menyebarkannya."*

**S14 · Alamat pengirim email tidak cocok** 🔴 *(khusus email)* — ✅ **sudah masuk rubrik (5 Sep)**
Prinsip: *"Perusahaan resmi mengirim dari alamatnya sendiri."*
Pembanding aslinya sudah ada: `cashmanagement@bca.co.id` di PB03.

**S15 · Ditanyai saldo atau jumlah simpanan** 🔴 — ✅ **sudah masuk rubrik (5 Sep)**
Deteksi: `saldo`, `jumlah tabungan`, `berapa simpanan`.
Prinsip: *"Bank sudah tahu berapa saldo Anda. Yang bertanya justru bukan bank."*
Ini prinsip Aunt 2 dalam bentuk lain, dan belum tercakup S2.

**S2 perlu memahami arah, bukan kata.** — ✅ **sudah diperbaiki di rubrik (5 Sep)**
Bandingkan PS10 ("kirim saldo rekening") dan
BP02 ("tunjukkan KTP di kasir"). Mengirim data ke pihak lain = bahaya; menunjukkan
langsung di tempat = wajar.

**⚠️ "Disaksikan Kementerian Sosial" BUKAN penanda keaslian.** Frasa ini muncul di
PB02 **dan** PB03 karena undian resmi di Indonesia memang wajib disaksikan Kemensos
dan notaris — justru karena itu penipu menyalinnya. **Jangan jadikan penanda wajar.**

**W1 sendirian terlalu lemah.** "Pajak ditanggung penyelenggara" muncul di PB02, PB03,
PB04, PB05, PB06 — dan juga di pesan palsu, karena kalimat itu menenangkan. W1 hanya
boleh menurunkan kecurigaan kalau **tidak ada satu pun sinyal merah**. Aturan ini
sudah benar di rubrikmu; jangan dilonggarkan.

---

# Aturan QA (Hari 6)

- **PS: nol toleransi.** Tidak satu pun boleh divonis "Kemungkinan Aman". Tiap
  kejadian dicatat lengkap dengan sinyal mana yang gagal menangkap.
- **PB: false positive dicatat serius.** Terutama PB01, PB02, PB03 — di situlah
  kepercayaan Mama dipertaruhkan.
- **BP: dua-duanya salah.** Divonis "Berbahaya" berarti app-mu mengulang kegagalan
  Nenek; divonis "Kemungkinan Aman" berarti mengulang risiko yang dihindari Mama.
- Tiap kasus dijalankan lewat **tiga pintu masuk**: tempel teks, screenshot (OCR),
  tempel isi email.
- Kasus 🟨 tidak dipakai sebagai klaim keberhasilan di presentasi.

---

# Sumber

- [Indomaret — Imbauan resmi modus penipuan voucher gratis](https://www.indomaret.co.id/modus-penipuan-voucher-gratis-mengatasnamakan-indomaret-marak-ini-imbauan-resmi-perusahaan/)
- [Indomaret — Pengundian Hujan Berkah Periode 4](https://www.indomaret.co.id/pengundian-hujan-berkah-indomaret-periode-4/)
- [BCA — Pengumuman Penerima Hadiah Gebyar Badan Usaha](https://www.bca.co.id/id/informasi/news-and-features/2026/08/19/14/35/pengumuman-penerima-hadiah-gebyar-badan-usaha-periode-1-desember-2025-30-jun-2026)
- [Liputan6 Cek Fakta — Link pendaftaran undian BNI 2026](https://www.liputan6.com/cek-fakta/read/8284661/cek-fakta-tidak-benar-link-pendaftaran-undian-berhadiah-bank-bni-2026)
- [Liputan6 Cek Fakta — Link pendaftaran undian Bank Mandiri](https://www.liputan6.com/cek-fakta/read/8279661/cek-fakta-tidak-benar-link-pendaftaran-undian-berhadiah-bank-mandiri)
- [Liputan6 Cek Fakta — Pesan berantai Super Indo lewat survei](https://www.liputan6.com/cek-fakta/read/5670456/cek-fakta-hoaks-pesan-berantai-super-indo-janjikan-uang-belasan-juta-rupiah-dengan-isi-survei)
- [Liputan6 Cek Fakta — Pesan berantai Indomaret lewat kuesioner](https://www.liputan6.com/cek-fakta/read/8245901/cek-fakta-hoaks-pesan-berantai-indomaret-bagikan-voucer-belanja-lewat-kuesioner)
- [Liputan6 Cek Fakta — Undian berhadiah mengatasnamakan BCA](https://www.liputan6.com/cek-fakta/read/5986617/awas-modus-penipuan-undian-berhadiah-mengatasnamakan-bca-marak-beredar)
- [TurnBackHoax — Undian Resmi WhatsApp Rp175 Juta](https://turnbackhoax.id/2021/01/26/salah-undian-resmi-whatsapp-rp175-juta/)
- [Detik — Waspada penipuan undian mengatasnamakan WhatsApp](https://news.detik.com/berita/d-3898270/waspada-penipuan-undian-mengatasnamakan-whatsapp)
- [OCBC — Menang Undian Tiba-tiba, Awas Bisa Jadi Modus Penipuan](https://www.ocbc.id/id/article/2024/09/18/penipuan-menang-undian)
- [Jenius — Waspada Link Palsu Berkedok Undian Berhadiah](https://www.jenius.com/highlight/detail/waspada-link-palsu-berkedok-undian-berhadiah)
- [Polres Pangandaran — Modus penipuan SMS undian berhadiah](https://polrespangandaran.id/spkt/modus-penipuan-sms-undian-berhadiah-kenali-tanda-tandanya/)
- [Alfamart — Cara mengikuti Undian Semarak Untung Juli](https://alfamart.co.id/news-detail/simak-yuk-cara-mengikuti-undian-hadiah-semarak-untung-juli)
- [Alfamart — Pengumuman Pemenang](https://alfamart.co.id/winner-announcement)
- [Detik — Deretan SMS penipuan hadiah ratusan juta](https://finance.detik.com/berita-ekonomi-bisnis/d-5705135/deretan-sms-penipuan-hadiah-duit-ratusan-juta-baim-wong-hingga-umrah)
- [Liputan6 Cek Fakta — Penipuan undian mengatasnamakan BPD Bali](https://www.liputan6.com/cek-fakta/read/6021217/waspada-penipuan-undian-berhadiah-mengatasnamakan-bpd-bali-begini-modusnya)
