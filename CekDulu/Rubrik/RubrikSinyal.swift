//
//  RubrikSinyal.swift
//  CekDulu — Hari 3
//
//  Salinan RUBRIK-SINYAL.md dalam bentuk data. Kalimat prinsip, penjelasan,
//  dan langkah diambil apa adanya dari sana — itu yang dibaca Mama.
//

import Foundation

enum Rubrik {

    // MARK: - 🔴 SINYAL MERAH — satu saja cukup untuk Berbahaya

    static let merah: [Sinyal] = [

        Sinyal(
            kode: "S1", nama: "Diminta mengirim uang ke rekening pribadi", bobot: .merah,
            prinsip: "Hadiah asli tidak pernah meminta Anda mentransfer uang ke rekening pribadi. Pajak hadiah memang ada, tapi diurus di gerai resmi saat Anda mengambil hadiah — bukan ditransfer dulu ke seseorang.",
            penjelasan: "Undian resmi memang kadang mensyaratkan pemenang menanggung pajak hadiah — itu wajar dan tertulis di syarat resminya yang bisa Anda baca sendiri. Yang tidak pernah wajar adalah mentransfer uang ke rekening seseorang sebelum hadiahnya ada wujudnya. Undian resmi mengurus pajak di gerai atau kantor mereka, saat Anda datang mengambil hadiah dan identitas Anda diperiksa.",
            langkah: ["Jangan transfer apa pun ke rekening pribadi.",
                      "Kalau pesan menyebut pajak hadiah, cari syarat resmi undiannya di situs resmi.",
                      "Nomor resmi dicari sendiri dari situs resmi atau struk belanja — jangan dari pesan itu."],
            hanyaJalur: nil,
            deteksi: { p in
                let kataUang = ["transfer", "ditransfer", "setor", "kirim uang", "biaya administrasi",
                                "biaya admin", "pajak hadiah", "ongkos kirim", "ongkir", "uang muka",
                                "booking fee", "biaya pengiriman", "tebus", "biaya pajak"]
                guard let idx = p.posisi(kataUang) else { return false }
                // Penguat 1 — rekening pribadi
                if p.punyaRekeningPribadi { return true }
                // Penguat 2 — uang diminta sebelum hadiah diterima
                if p.punya(["ditransfer dulu", "transfer dulu", "agar hadiah", "supaya hadiah",
                            "supaya bisa dikirim", "sebelum hadiah", "agar bisa diproses",
                            "bisa diproses", "untuk proses", "utk proses", "proses pencairan"]) { return true }
                // Penguat 3 — nominal menempel pada permintaan uangnya
                return p.adaNominalDekat(idx)
            }),

        Sinyal(
            kode: "S2", nama: "Minta data pribadi atau kode", bobot: .merah,
            prinsip: "Perusahaan yang benar sudah punya data Anda. Yang bertanya justru tidak punya.",
            penjelasan: "Bank sudah tahu nomor kartu Anda — merekalah yang menerbitkannya. Kalau ada yang menelepon atau mengirim pesan lalu menanyakan data itu, artinya dia bukan mereka. Khusus kode OTP, PIN, dan kata sandi: kode itu dibuat supaya hanya Anda yang tahu. Untuk KTP dan nomor rekening, yang menentukan adalah ke mana data itu pergi. Menunjukkan KTP di kasir itu wajar; mengirim fotonya lewat pesan itu lain — foto bisa disalin, disimpan, dan dipakai membuka pinjaman atas nama Anda bertahun-tahun kemudian.",
            langkah: ["Jangan pernah menyebutkan PIN, OTP, atau kata sandi kepada siapa pun.",
                      "Jangan mengirim foto KTP lewat pesan. Kalau harus menunjukkan identitas, lakukan di gerai resminya.",
                      "Kalau kode OTP sempat terkirim, segera hubungi bank lewat nomor di belakang kartu Anda."],
            hanyaJalur: nil,
            deteksi: { p in
                // Tingkat A — data rahasia.
                //
                // Dulu bagian ini menyala tanpa syarat. Akibatnya SMS penipuan
                // Shopee yang berbunyi "PIN:pemenang (C118D89)" ikut menyalakannya,
                // dan Mama membaca alasan "yang bertanya justru tidak punya" —
                // padahal pesan itu tidak menanyakan apa pun, ia memberi.
                //
                // Vonisnya waktu itu tetap benar karena sinyal lain menyala. Tapi
                // pada app yang seluruh nilainya ada di kata "kenapa", alasan yang
                // keliru sama merugikannya dengan vonis yang keliru.
                let rahasia = ["pin", "otp", "kode verifikasi", "kode otp", "password", "kata sandi",
                               "user id", "nomor kartu", "cvv", "cvc", "masa berlaku kartu", "m-banking"]
                let permintaan = ["kirim", "kirimkan", "masukkan", "sebutkan", "berikan", "beritahu",
                                  "balas", "ketik", "input", "konfirmasi", "verifikasi", "minta",
                                  "isi", "lampirkan", "upload", "unggah", "lengkapi", "daftarkan"]
                for kata in rahasia {
                    for r in p.kemunculan(kata) where !p.disangkalDiLuar(r.lowerBound) {
                        // Diminta → berbahaya, apa pun bentuk kalimatnya.
                        if p.adaKataUtuhDekat(permintaan, dari: r.lowerBound, jarak: 60) { return true }
                        // Jelas-jelas diberikan ("PIN: 12345") → bukan alasan ini.
                        if p.sedangDiberikan(di: r.lowerBound, panjangKata: kata.count) { continue }
                        // Tidak ada penanda arah sama sekali → tetap curigai.
                        return true
                    }
                }
                // Tingkat B — data identitas, periksa arahnya dulu
                let identitas = ["ktp", "nik", "nama ibu kandung", "nomor rekening", "no. rekening",
                                 "no rekening", "tanggal lahir", "data diri", "data pribadi"]
                guard p.punya(identitas) else { return false }
                if p.arahMenunjukkan && !p.arahMengirim { return false }
                return true   // arah mengirim, atau tidak ada penanda arah sama sekali
            }),

        Sinyal(
            kode: "S3", nama: "Kontak lewat nomor pribadi", bobot: .merah,
            prinsip: "Perusahaan besar tidak mengurus hadiah lewat WhatsApp pribadi.",
            penjelasan: "Indomaret, bank, dan perusahaan besar lain punya call center dan aplikasi resmi. Mereka tidak menugaskan seseorang dengan nomor HP pribadi untuk mengurus hadiah Anda. Nomor pribadi dipakai karena bisa dibuang dan diganti kapan saja — itu yang membuatnya sulit dilacak.",
            langkah: ["Jangan hubungi nomor yang tertulis di pesan itu.",
                      "Cari nomor resmi dari situs resmi perusahaan atau struk belanja.",
                      "Kalau nomornya berbeda, pesan itu palsu."],
            hanyaJalur: nil,
            deteksi: { p in
                if p.normal.contains("wa.me") { return true }
                // Ajakan menghubungi harus berada DEKAT nomornya, bukan sekadar
                // ada di suatu tempat dalam pesan.
                //
                // Dulu keduanya diperiksa terpisah, dan promo kuota resmi ikut
                // divonis Berbahaya: nomor yang terbaca ternyata nomor penerima
                // sendiri di sapaan pembuka, sedangkan kata "Hub" ada jauh di
                // baris lain. Nomor Mama sendiri dibaca sebagai nomor penipu.
                //
                // Batas kata juga wajib: "wa" tanpa itu ikut menyala di dalam
                // "wajar", "waspada", dan "warga".
                let ajakan = ["hub", "hubungi", "call", "telp", "telepon", "wa",
                              "whatsapp", "chat", "bpk", "ibu", "sdr", "kontak", "admin"]
                return p.posisiNomorTakDikenal.contains { idx in
                    p.adaKataUtuhDekat(ajakan, dari: idx, jarak: 45)
                }
            }),

        Sinyal(
            kode: "S4", nama: "Rekening atas nama perorangan", bobot: .merah,
            prinsip: "Uang perusahaan tidak masuk ke rekening pribadi seseorang.",
            penjelasan: "Kalau ini benar dari perusahaannya, rekening yang dipakai akan atas nama perusahaan — bukan atas nama seseorang. Rekening pribadi dipakai karena bisa dibuka dengan identitas pinjaman lalu ditinggalkan setelah uang masuk.",
            langkah: ["Jangan transfer.",
                      "Perhatikan nama pemilik rekening — kalau nama orang, bukan perusahaan, hentikan di situ."],
            hanyaJalur: nil,
            deteksi: { $0.punyaRekeningPribadi }),

        Sinyal(
            kode: "S5", nama: "Link mencurigakan", bobot: .merah,
            prinsip: "Perusahaan resmi memakai alamat webnya sendiri, bukan alamat gratisan.",
            penjelasan: "Indomaret memakai indomaret.co.id. Kalau alamatnya indomaret-undian2026.blogspot.com, itu situs gratisan yang siapa pun bisa buat dalam lima menit dan diberi nama mirip. Perhatikan bagian sebelum garis miring pertama — di situlah nama situs yang sebenarnya.",
            langkah: ["Jangan buka link-nya.",
                      "Ketik sendiri alamat resminya di browser, atau buka aplikasi resminya.",
                      "Kalau undiannya nyata, pengumumannya akan ada di sana juga."],
            hanyaJalur: nil,
            deteksi: { $0.punyaDomainMencurigakan }),

        Sinyal(
            kode: "S6", nama: "Diminta memasang aplikasi atau membuka file", bobot: .merah,
            prinsip: "Hadiah tidak perlu aplikasi baru. Aplikasi baru justru yang mengambil.",
            penjelasan: "Aplikasi di luar App Store bisa membaca isi HP Anda — pesan masuk, kode OTP, bahkan aplikasi bank. Tidak ada undian yang mengharuskan Anda memasang aplikasi baru untuk mengambil hadiah.",
            langkah: ["Jangan pasang, jangan buka file-nya.", "Hapus pesannya."],
            hanyaJalur: nil,
            deteksi: { $0.punya(["apk", "install aplikasi", "pasang aplikasi", "unduh aplikasi",
                                 "download file", "buka file", ".apk"]) }),

        Sinyal(
            kode: "S7", nama: "Diminta merahasiakan", bobot: .merah,
            prinsip: "Kabar baik yang benar tidak takut Anda ceritakan.",
            penjelasan: "Kalau Anda benar-benar menang, tidak ada alasan itu harus dirahasiakan dari keluarga. Permintaan merahasiakan ada karena mereka tahu: begitu Anda bertanya kepada anak atau saudara, penipuannya akan ketahuan.",
            langkah: ["Ceritakan pesan itu ke satu orang yang Anda percaya, sekarang."],
            hanyaJalur: nil,
            deteksi: { $0.punyaMentah(["jangan beritahu", "jangan bilang siapa", "dirahasiakan",
                                       "hanya untuk anda", "jangan sampai bocor", "rahasiakan"]) }),

        Sinyal(
            kode: "S13", nama: "Diminta menyebarkan ke orang lain", bobot: .merah,
            prinsip: "Hadiah asli tidak mengharuskan Anda menyebarkannya.",
            penjelasan: "Kalau hadiah itu benar-benar untuk Anda, tidak ada gunanya bagi mereka Anda meneruskannya ke orang lain. Syarat \"bagikan dulu\" ada karena pesan itu memang mencari korban baru — Anda diminta menjadi pengirimnya, dan orang akan percaya karena pesannya datang dari Anda.",
            langkah: ["Jangan teruskan ke siapa pun.",
                      "Kalau sudah terlanjur, beri tahu grupnya bahwa pesan itu penipuan."],
            hanyaJalur: nil,
            deteksi: { $0.punya(["bagikan ke", "share ke", "kirim ke 5", "teruskan pesan",
                                 "sebarkan", "forward ke", "undang teman", "ajak 5"]) }),

        Sinyal(
            kode: "S14", nama: "Alamat pengirim email tidak cocok", bobot: .merah,
            prinsip: "Perusahaan resmi mengirim dari alamatnya sendiri.",
            penjelasan: "Bank dan perusahaan besar punya alamat email mereka sendiri — BCA mengirim dari @bca.co.id, bukan dari Gmail. Perhatikan bagian setelah tanda @; di situlah nama pengirim yang sebenarnya. Nama yang tampil di depan bisa ditulis apa saja, termasuk \"Tim Resmi Indomaret\".",
            langkah: ["Lihat alamat email lengkap pengirim, bukan cuma nama yang tampil.",
                      "Bandingkan bagian setelah @ dengan alamat situs resmi perusahaannya.",
                      "Kalau berbeda, hapus emailnya."],
            hanyaJalur: [.email],
            deteksi: { p in
                guard let pengirim = p.pengirim,
                      let domain = pengirim.split(separator: "@").last.map(String.init) else { return false }
                return !DaftarResmi.domain.contains { domain.hasSuffix($0) }
            }),

        Sinyal(
            kode: "S15", nama: "Ditanyai saldo atau jumlah simpanan", bobot: .merah,
            prinsip: "Bank sudah tahu berapa saldo Anda. Yang bertanya justru bukan bank.",
            penjelasan: "Bank adalah pihak yang mencatat setiap rupiah di rekening Anda — mereka tidak perlu bertanya. Pertanyaan soal saldo dipakai penipu untuk memilih korban: mereka ingin tahu apakah Anda sepadan dengan usaha mereka. Menjawabnya saja sudah merugikan, bahkan sebelum ada uang yang berpindah.",
            langkah: ["Jangan sebutkan saldo Anda kepada siapa pun lewat pesan atau telepon.",
                      "Kalau sudah terlanjur, jangan lanjutkan percakapannya dan beri tahu keluarga."],
            hanyaJalur: nil,
            deteksi: { $0.punya(["saldo", "jumlah tabungan", "berapa simpanan", "isi rekening"]) }),
    ]

    // MARK: - 🟡 SINYAL KUNING

    static let kuning: [Sinyal] = [

        Sinyal(
            kode: "S8", nama: "Tidak pernah ikut undiannya", bobot: .kuning,
            prinsip: "Undian yang tidak pernah Anda ikuti, tidak bisa Anda menangkan.",
            penjelasan: "Ini pertanyaan pertama yang layak Anda ajukan pada diri sendiri. Tapi hati-hati: beberapa program undian berjalan otomatis dari poin belanja atau keanggotaan, jadi mungkin saja Anda terdaftar tanpa merasa mendaftar.",
            langkah: ["Ingat-ingat apakah Anda punya kartu anggota atau program poin di sana.",
                      "Cek pengumuman resminya lewat aplikasi atau situs resmi."],
            hanyaJalur: nil,
            // Tidak bisa dideteksi dari teks — jawabannya datang dari pengguna
            // lewat pertanyaan di layar Periksa.
            deteksi: { $0.keikutsertaan == .belumPernah }),

        Sinyal(
            kode: "S9", nama: "Didesak waktu", bobot: .kuning,
            prinsip: "Terburu-buru adalah alat mereka, bukan aturan undian.",
            penjelasan: "Desakan waktu dipakai supaya Anda tidak sempat bertanya kepada siapa pun. Undian resmi memberi waktu berhari-hari sampai berminggu-minggu, dan syaratnya bisa Anda baca di situs resmi.",
            langkah: ["Berhenti sejenak. Tidak ada hadiah asli yang hilang karena Anda menunggu satu hari.",
                      "Pastikan lewat kanal resmi sebelum melakukan apa pun."],
            hanyaJalur: nil,
            deteksi: { p in
                if p.punya(["segera", "hari ini juga", "hangus", "kadaluarsa", "kedaluwarsa",
                            "batas waktu", "buruan", "jangan lewatkan", "sebelum masa berlaku habis"]) { return true }
                // "1x24 jam" hanya jadi desakan kalau kata pemaksa ada DI DEKATNYA.
                // Alfamart menulis "star diterima maksimal 3x24 jam setelah belanja" —
                // itu keterangan layanan, bukan tenggat.
                guard let r = p.normal.range(of: #"\dx\s?24 jam"#, options: .regularExpression) else { return false }
                return p.adaKataDekat(["batas", "konfirmasi", "segera", "berakhir", "terakhir",
                                       "tunggu"], dari: r.lowerBound, jarak: 40)
            }),

        Sinyal(
            kode: "S10", nama: "Kode unik sebagai bukti", bobot: .kuning,
            prinsip: "Kode yang mereka kirim sendiri tidak membuktikan apa pun.",
            penjelasan: "Kode itu terlihat resmi, dan memang itu tujuannya. Tapi kode itu mereka yang membuat dan mereka yang mengirim — siapa pun bisa mengarang deretan huruf dan angka. Bukti yang sebenarnya hanya satu: pengumuman di kanal resmi perusahaan.",
            langkah: ["Cek nama Anda di daftar pemenang resmi, bukan di pesan itu."],
            hanyaJalur: nil,
            deteksi: { p in
                if p.punyaMentah(["kode pin", "kode pemenang", "nomor undian", "id pemenang",
                                  "kode unik", "kode:"]) { return true }
                // klaim langsung "Anda menang" tanpa mengarahkan mengecek sendiri
                return p.punyaMentah(["anda terpilih", "anda memenangkan", "anda beruntung",
                                      "anda telah terpilih", "anda resmi", "anda menang",
                                      "terpilih sebagai pemenang", "anda termasuk pemenang",
                                      "kamu beruntung", "anda mendapat"])
            }),

        Sinyal(
            kode: "S11", nama: "Hadiah tidak sebanding", bobot: .kuning,
            prinsip: "Hadiah yang terlalu besar untuk usaha yang terlalu kecil, patut dicurigai.",
            penjelasan: "Undian resmi biasanya sebanding dengan program yang menaunginya. Hadiah mobil untuk orang yang tidak pernah ikut apa pun adalah umpan — dibuat besar supaya Anda terlalu senang untuk memeriksa. Ini bukan bukti penipuan, tapi alasan kuat untuk memeriksa lebih teliti.",
            langkah: ["Cek ada tidaknya program undian itu di situs resmi."],
            hanyaJalur: nil,
            deteksi: { p in
                if p.nominalTerbesar >= 50_000_000 { return true }
                // Barang mewah saja tidak cukup — pengumuman resmi juga menyebut
                // mobil dan motor. Yang mencurigakan adalah barang mewah yang
                // digabung klaim "Anda menang".
                let barangMewah = p.punyaMentah(["mobil", "motor", "rumah", "emas batangan",
                                                 "avanza", "alphard", "bmw", "mercedes",
                                                 "pajero", "sepeda motor"])
                let klaimPersonal = p.punyaMentah(["anda terpilih", "anda memenangkan", "anda beruntung",
                                                   "anda mendapat", "anda menang", "anda telah terpilih",
                                                   "terpilih sebagai pemenang", "memenangkan hadiah",
                                                   "anda pemenang"])
                return barangMewah && klaimPersonal
            }),

        Sinyal(
            kode: "S12", nama: "Cara penulisan berantakan", bobot: .kuning,
            prinsip: "Perusahaan besar punya orang yang memeriksa tulisannya.",
            penjelasan: "Pesan resmi biasanya rapi dan seragam, karena melewati beberapa tangan sebelum dikirim. Tapi ini sinyal paling lemah — penipu sekarang banyak yang menulis rapi. Jangan pernah menyimpulkan sebuah pesan aman hanya karena tulisannya rapi.",
            langkah: ["Jangan jadikan ini alasan utama. Periksa sinyal lain."],
            hanyaJalur: nil,
            deteksi: { p in
                // Angka di tengah kata dibuang dari sinyal ini.
                //
                // Maksudnya menangkap penyamaran seperti "tr4nsfer". Yang
                // tertangkap justru "Se7uju" — nama program Alfamart yang asli.
                // Aturan ini tidak bisa membedakan penyamaran dari nama merek,
                // dan tidak ada kasus penipuan di test set yang vonisnya
                // bergantung padanya: PS02 tetap Berbahaya lewat S5.
                //
                // Ambang huruf kapital dinaikkan 0.30 → 0.40. Pengumuman resmi
                // Indonesia lazim memakai judul berhuruf besar; pada ambang lama
                // pengumuman Indomaret yang asli (0.32) ikut tertandai, padahal
                // ia lebih "tenang" daripada PS04 yang penipuan (0.45). PS05
                // (0.31) kehilangan sinyal ini tapi tetap Berbahaya lewat S2.
                // Penggantinya: tanda baca yang menempel huruf berikutnya
                // ("selamat!Anda"). Menyala di dua pesan penipuan dan nol pesan
                // asli — dan bisa dijelaskan ke Mama, tidak seperti "hurufnya
                // besar semua".
                p.punyaSeruBeruntun || p.rasioKapital > 0.40 || p.punyaSpasiHilang
            }),
    ]

    // MARK: - 🟢 PENANDA WAJAR

    static let wajar: [Sinyal] = [

        penanda("W1", "Menyebut tidak memungut biaya",
                prinsip: "Pesan ini sendiri yang bilang tidak ada biaya. Pegang kalimat itu.",
                penjelasan: "Pesan ini menegaskan bahwa hadiahnya tidak dipungut biaya. Perusahaan menulis kalimat seperti itu justru karena mereka tahu banyak penipuan yang meminta uang di muka. Ini pertanda baik — tapi bukan jaminan, karena kalimatnya bisa ditiru. Yang menentukan bukan janjinya, melainkan apa yang terjadi nanti: kalau ada yang tetap meminta uang, pesan ini membantah dirinya sendiri.",
                langkah: ["Kalau nanti ada yang meminta uang dengan alasan apa pun — pajak, ongkos kirim, biaya administrasi — berhenti di situ.",
                          "Pastikan dulu lewat kontak resmi di bawah sebelum melakukan apa pun."],
                { $0.punyaMentah(["tidak memungut biaya", "tidak dipungut biaya", "gratis tanpa biaya",
                                  "tidak pernah meminta pembayaran", "tidak memungut", "ditanggung oleh",
                                  "tidak akan dipungut", "bebas biaya"]) }),

        penanda("W2", "Mengarahkan ke kanal resmi",
                prinsip: "Pesan ini menyuruh Anda ke kanal resminya, bukan ke nomor pribadi.",
                penjelasan: "Pesan ini mengarahkan Anda ke aplikasi atau situs resmi. Itu kebalikan dari pola penipuan, yang selalu berusaha menarik Anda ke nomor WhatsApp atau tautan pribadi supaya percakapannya lepas dari pengawasan perusahaan. Tetap ada satu syarat: bukalah aplikasinya sendiri dari ponsel Anda, jangan lewat tautan yang ada di pesan ini.",
                langkah: ["Buka sendiri aplikasi atau situsnya, jangan menekan tautan di pesan.",
                          "Kalau isi pengumuman di sana tidak sama dengan pesan ini, pesan ini palsu."],
                { p in DaftarResmi.domain.contains { p.normal.contains($0) }
                    || p.punyaMentah(["kanal resmi", "situs resmi", "aplikasi resmi", "media sosial resmi",
                                      "akun resmi", "klik indomaret", "poinku", "alfagift", "halo bca",
                                      "wondr by bni", "livin", "terverifikasi", "centang biru"]) }),

        penanda("W3", "Tidak ada permintaan uang, data, atau kontak pribadi",
                prinsip: "Sampai di sini tidak ada yang diminta dari Anda. Kerugian selalu dimulai dari permintaan.",
                penjelasan: "CekDulu memeriksa empat permintaan yang paling sering dipakai penipu: minta transfer biaya, minta data rahasia seperti PIN atau kode OTP, minta menghubungi nomor pribadi, dan minta membuka tautan mencurigakan. Tidak satu pun muncul di pesan ini. Pesan yang tidak meminta apa-apa belum bisa merugikan Anda — kerugian baru mulai saat ada yang diminta.",
                langkah: ["Simpan pesannya. Kalau nanti datang pesan susulan yang meminta sesuatu, itulah tanda bahayanya.",
                          "Jangan membalas pesan ini untuk bertanya lebih lanjut."],
                { p in !(Rubrik.merah.first { $0.kode == "S1" }!.deteksi(p))
                    && !(Rubrik.merah.first { $0.kode == "S2" }!.deteksi(p))
                    && !(Rubrik.merah.first { $0.kode == "S3" }!.deteksi(p))
                    && !(Rubrik.merah.first { $0.kode == "S4" }!.deteksi(p)) }),

        penanda("W4", "Menyebut program yang memang diikuti pengguna",
                prinsip: "Anda memang terdaftar di sana, jadi menang bukan hal yang mustahil.",
                penjelasan: "Anda menjawab bahwa Anda memang pelanggan atau anggota program yang disebut di pesan ini. Itu membuat undiannya masuk akal — berbeda dengan pesan yang mengaku dari perusahaan yang tidak pernah Anda hubungi sama sekali. Tapi ingat bahwa penipu juga menebak: mereka mengirim pesan atas nama merek besar ke ribuan nomor sekaligus, dan sebagian penerimanya memang pelanggan.",
                langkah: ["Cek daftar pemenang di aplikasi resminya sendiri.",
                          "Kalau nama Anda tidak ada di sana, pesan ini palsu."],
                { $0.keikutsertaan == .pernah }),

        penanda("W5", "Sapaan umum yang wajar untuk pengumuman massal",
                prinsip: "Pesan ini tidak mengaku Anda sudah menang. Penipuan hampir selalu mengaku.",
                penjelasan: "Pesan ini menyapa dengan sebutan umum seperti “Pelanggan Yth” dan tidak menyatakan bahwa Anda perorangan memenangkan sesuatu. Itu pola pengumuman massal yang biasa — perusahaan memang mengirim keterangan yang sama kepada semua pelanggannya. Penipuan bekerja terbalik: mereka perlu Anda merasa terpilih secara khusus supaya Anda menanggapi.",
                langkah: ["Bandingkan dengan pengumuman yang sama di akun resminya.",
                          "Kalau datang pesan susulan yang bilang Anda menang secara pribadi, curigai."],
                { p in p.punyaMentah(["pelanggan yth", "sahabat", "nasabah yth", "pelanggan setia"])
                    && !p.punyaMentah(["anda terpilih", "anda memenangkan", "anda beruntung"]) }),
    ]

    /// Penanda wajar punya kalimat lengkap seperti sinyal lain. Sebelum Hari 6
    /// bagian ini kosong, dan akibatnya vonis "Kemungkinan Aman" tampil tanpa
    /// satu pun alasan — persis kegagalan yang dilarang di RUBRIK-SINYAL.md.
    private static func penanda(_ kode: String, _ nama: String,
                                prinsip: String, penjelasan: String, langkah: [String],
                                _ deteksi: @escaping (Pesan) -> Bool) -> Sinyal {
        Sinyal(kode: kode, nama: nama, bobot: .wajar, prinsip: prinsip,
               penjelasan: penjelasan, langkah: langkah, hanyaJalur: nil, deteksi: deteksi)
    }

    static var semua: [Sinyal] { merah + kuning + wajar }
}
