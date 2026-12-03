//
//  Deteksi.swift
//  CekDulu — Hari 3
//
//  Alat bantu pencocokan. Semua bekerja di atas `Pesan.normal`
//  (huruf kecil, spasi rapi) supaya tidak peka huruf besar/kecil.
//

import Foundation

extension Pesan {

    // MARK: - Pencocokan kata

    /// Ada salah satu kata/frasa ini, dan tidak sedang disangkal.
    func punya(_ kataKunci: [String]) -> Bool {
        posisi(kataKunci) != nil
    }

    /// Posisi kemunculan pertama yang TIDAK sedang disangkal.
    /// Penyangkalan penting untuk teks peringatan resmi seperti
    /// "Kami tidak pernah meminta transfer" — kata kuncinya ada,
    /// tapi maksudnya justru memperingatkan.
    func posisi(_ kataKunci: [String]) -> String.Index? {
        for kata in kataKunci {
            for r in kemunculan(kata) where !disangkal(sebelum: r.lowerBound) {
                return r.lowerBound
            }
        }
        return nil
    }

    /// Semua kemunculan sebuah kata kunci.
    ///
    /// Kata yang seluruhnya huruf/angka dicocokkan dengan **batas kata**, supaya
    /// "pin" tidak ikut menyala di "Kempinski" dan "an." tidak menyala di
    /// "penipuan." — dua kesalahan nyata yang ditemukan runner Hari 3.
    func kemunculan(_ kata: String) -> [Range<String.Index>] {
        let polos = kata.allSatisfy { $0.isLetter || $0.isNumber || $0 == " " || $0 == "-" }
        guard polos else { return kemunculanMentah(kata) }
        let pola = #"(?<![\p{L}\p{N}])"# + NSRegularExpression.escapedPattern(for: kata) + #"(?![\p{L}\p{N}])"#
        var hasil: [Range<String.Index>] = []
        var cari = normal.startIndex
        while let r = normal.range(of: pola, options: .regularExpression, range: cari..<normal.endIndex) {
            hasil.append(r)
            cari = r.upperBound
        }
        return hasil
    }

    private func kemunculanMentah(_ kata: String) -> [Range<String.Index>] {
        var hasil: [Range<String.Index>] = []
        var cari = normal.startIndex
        while let r = normal.range(of: kata, range: cari..<normal.endIndex) {
            hasil.append(r)
            cari = r.upperBound
        }
        return hasil
    }

    /// Ada kata penyangkal yang benar-benar MENYANGKAL kata kunci ini.
    ///
    /// Versi lama memindai 70 huruf ke belakang tanpa peduli batas kalimat.
    /// Akibatnya "Jangan sampai hangus, segera transfer" ikut dimatikan — kata
    /// "jangan" di situ tidak menyangkal transfernya, ia mengajak. Penipu tidak
    /// perlu tahu soal app ini untuk memicunya; kalimat semacam itu justru khas
    /// penipuan.
    ///
    /// Sekarang jendelanya berhenti di batas klausa terdekat (. ! ? , ; atau
    /// baris baru). Peringatan resmi menaruh penyangkalnya di klausa yang sama
    /// — "Kami tidak pernah memungut biaya" — sedangkan ajakan penipuan hampir
    /// selalu berganti klausa dulu.
    private func disangkal(sebelum idx: String.Index) -> Bool {
        let penyangkal = ["tidak pernah", "tidak akan", "tidak memungut", "tidak dipungut",
                          "tidak meminta", "tidak memiliki", "tidak mengadakan", "tanpa",
                          "jangan", "waspadai", "waspada", "hati-hati", "berhati-hati",
                          "bukan", "abaikan", "hindari", "awas", "tidak benar", "penipuan"]
        let batas = normal.index(idx, offsetBy: -120, limitedBy: normal.startIndex) ?? normal.startIndex
        var mulai = batas
        // Mundur dari kata kunci sampai bertemu batas klausa.
        var jalan = batas
        while jalan < idx {
            if batasKlausa(di: jalan) { mulai = normal.index(after: jalan) }
            jalan = normal.index(after: jalan)
        }
        let jendela = String(normal[mulai..<idx])
        // Batas kata juga wajib di sini. Tanpa itu "kawasaki" mengandung "awas",
        // dan permintaan saldo di pesan Mandiri palsu ikut dimatikan.
        return penyangkal.contains { kata in
            let pola = #"(?<![\p{L}\p{N}])"# + NSRegularExpression.escapedPattern(for: kata) + #"(?![\p{L}\p{N}])"#
            return jendela.range(of: pola, options: .regularExpression) != nil
        }
    }

    /// Versi terbuka dari `disangkal`, dipakai S2 yang perlu memeriksa tiap
    /// kemunculan satu per satu, bukan hanya yang pertama.
    func disangkalDiLuar(_ idx: String.Index) -> Bool { disangkal(sebelum: idx) }

    /// Tanda baca di posisi ini memisahkan dua klausa?
    ///
    /// Titik dan koma di antara dua angka TIDAK memisahkan apa pun — itu bagian
    /// dari "Rp150.000". Tanpa pengecualian ini, angka rupiah memotong kalimat
    /// jadi dua, dan penyangkal di depannya jadi tidak terlihat: peringatan resmi
    /// "Waspadai penipuan yang meminta transfer Rp150.000 ke rekening a/n Budi"
    /// ikut divonis Berbahaya.
    private func batasKlausa(di i: String.Index) -> Bool {
        let c = normal[i]
        guard "!?;\n".contains(c) == false else { return true }
        guard c == "." || c == "," else { return false }

        let sebelum = i > normal.startIndex ? normal[normal.index(before: i)] : " "
        let j = normal.index(after: i)
        let sesudah = j < normal.endIndex ? normal[j] : " "
        return !(sebelum.isNumber && sesudah.isNumber)
    }

    /// Pencocokan mentah, tanpa memeriksa penyangkalan.
    /// Dipakai untuk hal yang sifatnya "ada tidaknya", bukan "diminta tidaknya" —
    /// misalnya menentukan apakah pesan ini tentang undian.
    func punyaMentah(_ kataKunci: [String]) -> Bool {
        kataKunci.contains { normal.contains($0) }
    }

    /// Cocok dengan pola regex.
    func cocok(_ pola: String) -> Bool {
        normal.range(of: pola, options: .regularExpression) != nil
    }

    // MARK: - Ciri khusus

    /// Semua nomor HP di dalam pesan, sudah dinormalkan jadi angka saja.
    var nomorHP: [String] {
        var hasil: [String] = []
        var cari = normal.startIndex
        let pola = #"(\+?62[\s\-.]?8|\b08)[\d\s\-.]{7,14}"#
        while let r = normal.range(of: pola, options: .regularExpression, range: cari..<normal.endIndex) {
            var angka = String(normal[r]).replacingOccurrences(of: #"[^\d]"#, with: "", options: .regularExpression)
            if angka.hasPrefix("62") { angka = "0" + angka.dropFirst(2) }
            hasil.append(angka)
            cari = r.upperBound
        }
        return hasil
    }

    /// Nomor layanan pendek (1500xxx, 14017) — bukan nomor pribadi.
    var punyaNomorLayanan: Bool {
        cocok(#"\b1(500|4)\d{3,4}\b"#)
    }

    /// Semua nominal rupiah beserta posisinya, dalam satuan rupiah penuh.
    var nominal: [(nilai: Double, posisi: String.Index)] {
        var hasil: [(Double, String.Index)] = []
        let pola = #"rp\.?\s?([\d][\d.,]*)\s?(juta|jt|miliar|m)?"#
        var cari = normal.startIndex
        while let r = normal.range(of: pola, options: .regularExpression, range: cari..<normal.endIndex) {
            let potongan = String(normal[r])
            let angkaTeks = potongan
                .replacingOccurrences(of: #"[^\d.,]"#, with: "", options: .regularExpression)
                .replacingOccurrences(of: ".", with: "")
                .replacingOccurrences(of: ",", with: "")
            if var n = Double(angkaTeks) {
                if potongan.contains("juta") || potongan.contains("jt") { n *= 1_000_000 }
                if potongan.contains("miliar") { n *= 1_000_000_000 }
                hasil.append((n, r.lowerBound))
            }
            cari = r.upperBound
        }
        // bentuk "100jt" tanpa "Rp"
        var cari2 = normal.startIndex
        while let r = normal.range(of: #"\b(\d+)\s?(jt|juta)\b"#, options: .regularExpression, range: cari2..<normal.endIndex) {
            let angka = String(normal[r]).replacingOccurrences(of: #"[^\d]"#, with: "", options: .regularExpression)
            if let n = Double(angka) { hasil.append((n * 1_000_000, r.lowerBound)) }
            cari2 = r.upperBound
        }
        return hasil
    }

    var nominalTerbesar: Double { nominal.map(\.nilai).max() ?? 0 }

    /// Ada nominal rupiah dalam ~70 huruf dari posisi ini —
    /// dipakai S1 untuk memastikan angkanya menempel pada permintaan uangnya,
    /// bukan sekadar ada di tempat lain dalam pesan.
    func adaNominalDekat(_ idx: String.Index, jarak: Int = 70) -> Bool {
        nominal.contains { n in
            let d = abs(normal.distance(from: idx, to: n.posisi))
            return d <= jarak
        }
    }

    /// Seperti `adaKataDekat`, tapi dengan batas kata — supaya "wa" tidak ikut
    /// menyala di dalam "wajar", "waspada", atau "warga".
    func adaKataUtuhDekat(_ kataKunci: [String], dari idx: String.Index, jarak: Int = 45) -> Bool {
        let awal = normal.index(idx, offsetBy: -jarak, limitedBy: normal.startIndex) ?? normal.startIndex
        let akhir = normal.index(idx, offsetBy: jarak, limitedBy: normal.endIndex) ?? normal.endIndex
        let jendela = String(normal[awal..<akhir])
        return kataKunci.contains { kata in
            let pola = #"(?<![\p{L}\p{N}])"# + NSRegularExpression.escapedPattern(for: kata) + #"(?![\p{L}\p{N}])"#
            return jendela.range(of: pola, options: .regularExpression) != nil
        }
    }

    /// Kata kunci di posisi ini sedang DIBERIKAN, bukan diminta —
    /// pola "PIN:pemenang", "kode Anda adalah 12345".
    ///
    /// Bedanya menentukan: pesan yang MEMINTA kode Anda berbahaya, pesan yang
    /// MENGIRIM kode buatannya sendiri tidak berbahaya karena itu. Menyamakan
    /// keduanya membuat app memberi alasan yang keliru.
    func sedangDiberikan(di idx: String.Index, panjangKata: Int) -> Bool {
        guard let mulai = normal.index(idx, offsetBy: panjangKata, limitedBy: normal.endIndex) else {
            return false
        }
        let sesudah = String(normal[mulai...].prefix(24))
        return sesudah.range(of: #"^\s*(:|=|adalah\s|anda\s*(adalah|:))\s*\S"#,
                             options: .regularExpression) != nil
    }

    /// Posisi tiap nomor HP yang bukan nomor resmi terdaftar.
    var posisiNomorTakDikenal: [String.Index] {
        var hasil: [String.Index] = []
        var cari = normal.startIndex
        let pola = #"(\+?62[\s\-.]?8|\b08)[\d\s\-.]{7,14}"#
        while let r = normal.range(of: pola, options: .regularExpression, range: cari..<normal.endIndex) {
            var angka = String(normal[r]).replacingOccurrences(of: #"[^\d]"#, with: "", options: .regularExpression)
            if angka.hasPrefix("62") { angka = "0" + angka.dropFirst(2) }
            if !DaftarResmi.nomor.contains(angka) { hasil.append(r.lowerBound) }
            cari = r.upperBound
        }
        return hasil
    }

    /// Ada salah satu kata ini dalam `jarak` huruf dari posisi tertentu.
    func adaKataDekat(_ kataKunci: [String], dari idx: String.Index, jarak: Int = 45) -> Bool {
        let awal = normal.index(idx, offsetBy: -jarak, limitedBy: normal.startIndex) ?? normal.startIndex
        let akhir = normal.index(idx, offsetBy: jarak, limitedBy: normal.endIndex) ?? normal.endIndex
        let jendela = String(normal[awal..<akhir])
        return kataKunci.contains { jendela.contains($0) }
    }

    /// Domain yang bukan milik resmi merek mana pun.
    var punyaDomainMencurigakan: Bool {
        let gratisan = ["blogspot", "wordpress", "weebly", "bit.ly", "tinyurl", "s.id",
                        "cutt.ly", "wa.me", ".xyz", ".top", ".online", ".site", ".web.id",
                        ".link", ".click", ".shop"]
        if gratisan.contains(where: { normal.contains($0) }) { return true }

        // ada alamat web / tautan?
        guard cocok(#"(https?://|www\.|\b[a-z0-9\-]+\.(com|net|id|co\.id|org)\b)"#) else { return false }
        // ...dan bukan salah satu domain resmi yang dikenal
        return !DaftarResmi.domain.contains { normal.contains($0) }
    }

    /// Rekening atas nama perorangan — bukan atas nama PT/CV.
    var punyaRekeningPribadi: Bool {
        // Dua hal yang dulu salah di sini.
        //
        // Pertama, S4 satu-satunya sinyal merah yang mengabaikan penyangkalan.
        // Akibatnya peringatan resmi yang MENGUTIP nama rekening penipu —
        // "Waspadai penipuan yang meminta transfer ke rekening a/n Budi" —
        // ikut divonis Berbahaya. Sekarang tiap kemunculan diperiksa penyangkalnya
        // seperti sinyal merah lainnya.
        //
        // Kedua, dulu hanya kemunculan PERTAMA yang diperiksa. Pesan yang membuka
        // dengan kutipan peringatan lalu menaruh rekening aslinya di bawah akan
        // lolos. Sekarang semuanya ditelusuri, dan satu yang lolos saja cukup.
        let pola = #"(?<![\p{L}\p{N}])(a/n|an\.|atas nama)\s*:?\s*"#
        let badanUsaha = ["pt ", "pt.", "cv ", "cv.", "tbk", "persero", "koperasi"]

        var cari = normal.startIndex
        while let r = normal.range(of: pola, options: .regularExpression,
                                   range: cari..<normal.endIndex) {
            cari = r.upperBound
            if disangkal(sebelum: r.lowerBound) { continue }
            let sesudah = normal[r.upperBound...].prefix(30)
            if !badanUsaha.contains(where: { sesudah.hasPrefix($0) || sesudah.contains($0) }) {
                return true
            }
        }
        return false
    }

    // MARK: - Arah data (untuk S2 tingkat B)

    var arahMengirim: Bool {
        punya(["kirim", "kirimkan", "unggah", "upload", "lampirkan", "balas dengan",
               "isi formulir", "isi form", "masukkan", "ketik", "sebutkan",
               "foto ktp", "selfie", "scan", "input", "daftarkan"])
    }

    var arahMenunjukkan: Bool {
        punya(["tunjukkan", "perlihatkan", "bawa", "datang ke", "di kasir", "di gerai",
               "gerai terdekat", "di kantor cabang", "saat pengambilan", "ambil di"])
    }

    // MARK: - Cara penulisan

    var rasioKapital: Double {
        let huruf = asli.filter { $0.isLetter }
        guard huruf.count > 20 else { return 0 }
        let besar = huruf.filter { $0.isUppercase }
        return Double(besar.count) / Double(huruf.count)
    }

    var punyaSeruBeruntun: Bool { asli.contains("!!") }

    /// Angka disisipkan di tengah kata untuk menyamar atau mengelabui penyaring:
    /// C3K, IND8842, Se7uju.
    ///
    /// Versi sebelumnya hanya menghitung yang berhuruf besar, supaya nama program
    /// resmi Alfamart "Se7uju" tidak ikut kena. Aturan itu dibuang: batasnya
    /// dicari setelah melihat jawaban test set, dan tidak bisa dijelaskan sebagai
    /// prinsip kepada pengguna. Konsekuensinya diterima — lihat PB-U4 di TEST-SET.md.
    /// Tanda seru, tanya, atau koma yang langsung menempel huruf berikutnya —
    /// "selamat!Anda". Penanda tulisan berantakan yang jauh lebih bersih
    /// daripada rasio huruf kapital: di seluruh test set ia menyala pada dua
    /// pesan penipuan dan tidak satu pun pesan asli.
    ///
    /// Titik sengaja tidak dihitung. "indomaret.co.id" dan "PT.WhatsApp" bukan
    /// tulisan berantakan, dan menghitungnya akan menandai hampir semua pesan.
    var punyaSpasiHilang: Bool {
        cocok(#"[!?,]\p{L}"#)
    }

    var punyaAngkaSisipan: Bool {
        cocok(#"(?<![\p{L}\p{N}])\p{L}{1,5}\d+\p{L}{1,5}(?![\p{L}\p{N}])"#)
    }

    // MARK: - Cakupan

    /// Banyaknya kata. Dipakai MesinRubrik untuk menolak menilai teks yang
    /// terlalu sedikit — lihat alasannya di sana.
    var jumlahKata: Int {
        normal.split(whereSeparator: { $0 == " " || $0 == "\n" }).count
    }

    /// Pesan ini tentang undian berhadiah?
    var tentangUndian: Bool {
        // Kata yang sendirian sudah cukup menandai pesan undian.
        let kuat = ["undian", "hadiah", "berhadiah", "pemenang", "memenangkan", "menang",
                    "giveaway", "doorprize", "grand prize", "gebyar", "pengundian",
                    "lottery", "prize", "winner"]
        if punyaMentah(kuat) { return true }

        // Kata yang sendirian TIDAK cukup. "Selamat" muncul di hampir semua
        // promo — SMS kuota operator dulu ikut tertarik masuk dan dinilai
        // dengan rubrik undian, padahal bukan undian. Baru dianggap undian
        // kalau setidaknya dua penanda lemah muncul bersamaan.
        let lemah = ["selamat", "beruntung", "terpilih", "congratulations", "gift",
                     "voucher", "kupon", "kode pin", "anda mendapat",
                     // "klaim" dan "pencairan" masuk setelah menemukan bahwa
                     // "Selamat! Klaim sekarang, transfer..." lolos dari cakupan
                     // hanya karena tidak menyebut kata "hadiah".
                     "klaim", "pencairan", "penarikan hadiah"]
        return lemah.filter { normal.contains($0) }.count >= 2
    }
}

// MARK: - Daftar domain resmi (Lapisan B)

enum DaftarResmi {
    /// Nomor resmi dari Lapisan B, angka saja. Dipakai supaya S3 tidak
    /// menyalakan alarm pada pengumuman resmi yang memuat nomor WA resminya.
    static let nomor = [
        "08111500280",   // Indomaret
        "08111500998",   // BCA
        "08121214017",   // BRI (Sabrina)
        "08118414000",   // Mandiri
    ]

    static let domain = [
        "indomaret.co.id", "alfamart.co.id", "alfamartku.com", "superindo.co.id",
        "bca.co.id", "bri.co.id", "bankmandiri.co.id", "bni.co.id", "bni.id",
        "bpdbali.co.id", "shopee.co.id", "tokopedia.com", "blibli.com"
    ]
}
