//
//  MesinRubrik.swift
//  CekDulu — Hari 3
//
//  Otak app. Deterministik: teks yang sama selalu memberi hasil yang sama.
//  Aturan vonisnya disalin dari bagian "Aturan vonis" di RUBRIK-SINYAL.md.
//

import Foundation

enum MesinRubrik {

    /// Menentukan jalur masuk sendiri, tanpa perlu ditanyakan ke pengguna.
    /// Mama tidak seharusnya diminta memberi tahu app bahwa pesannya "dari email" —
    /// itu urusan teknis, dan salah pilih berarti S14 mati diam-diam.
    static func periksa(_ teks: String, dariGambar: Bool,
                        keikutsertaan: Keikutsertaan = .belumDitanya) -> Hasil {
        let jalur: Jalur
        if dariGambar {
            jalur = .screenshot
        } else if Pesan(teks).pengirim != nil {
            jalur = .email
        } else {
            jalur = .pesan
        }
        return periksa(teks, jalur: jalur, keikutsertaan: keikutsertaan)
    }

    static func periksa(_ teks: String, jalur: Jalur = .pesan,
                        keikutsertaan: Keikutsertaan = .belumDitanya) -> Hasil {
        let pesan = Pesan(teks, jalur: jalur, keikutsertaan: keikutsertaan)

        // Batas cakupan: app ini hanya menilai pesan undian berhadiah.
        guard pesan.tentangUndian else {
            return Hasil(vonis: .bukanUndian, merah: [], kuning: [], wajar: [], jalur: jalur)
        }

        let merah  = Rubrik.merah.filter  { $0.berlaku(di: jalur) && $0.deteksi(pesan) }
        let kuning = Rubrik.kuning.filter { $0.berlaku(di: jalur) && $0.deteksi(pesan) }
        let wajar  = Rubrik.wajar.filter  { $0.berlaku(di: jalur) && $0.deteksi(pesan) }

        return Hasil(vonis: vonis(merah: merah, kuning: kuning, wajar: wajar,
                                  cukupTeks: pesan.jumlahKata >= kataMinimal),
                     merah: merah, kuning: kuning, wajar: wajar, jalur: jalur)
    }

    /// Di bawah ini app menolak menyatakan AMAN — tapi tetap boleh menyatakan
    /// berbahaya. Lihat alasannya di aturan vonis.
    ///
    /// Kasus asli terpendek di test set (PB-P1) panjangnya 22 kata, jadi ambang
    /// ini tidak menyentuh satu pun pesan asli yang sudah diuji.
    static let kataMinimal = 12

    /// Dijalankan berurutan, berhenti di kecocokan pertama.
    ///
    /// Baris 3 dan 6 sengaja dinaikkan ke "Perlu Dipastikan", bukan diturunkan
    /// ke "Kemungkinan Aman": false negative adalah kesalahan terparah.
    private static func vonis(merah: [Sinyal], kuning: [Sinyal], wajar: [Sinyal],
                              cukupTeks: Bool) -> Vonis {
        if !merah.isEmpty                          { return .berbahaya }        // 1
        // Tambahan Hari 3 — lihat CATATAN-HARI-3.md.
        // Sinyal kuning lemah sendirian, tapi tiga sekaligus adalah pola yang
        // sama sekali tidak muncul di pengumuman resmi mana pun.
        if kuning.count >= 3                       { return .berbahaya }        // 1b
        if kuning.count >= 2                       { return .perluDipastikan }  // 2
        if kuning.count == 1                       { return .perluDipastikan }  // 3

        // Sampai di sini pesannya bersih. Tapi "bersih" pada teks yang terlalu
        // sedikit tidak berarti apa-apa: vonis hijau lahir dari W3 — "tidak ada
        // yang diminta dari Anda" — dan pada potongan tiga kata memang tidak ada
        // yang diminta, karena tidak ada teksnya. Itu bukan bukti aman, itu bukti
        // belum diperiksa. Bahayanya nyata lewat OCR: foto yang kurang terbaca
        // dulu dijawab "Kemungkinan Aman".
        //
        // Perhatikan letaknya SESUDAH pemeriksaan merah dan kuning, bukan di awal.
        // Bukti bahaya tetap dihitung berapa pun pendeknya pesan — PS13 hanya
        // tujuh kata dan tetap harus Berbahaya. Yang dibatasi cuma hak untuk
        // menyatakan aman.
        if !cukupTeks                              { return .teksKurang }       // 4
        if wajar.isEmpty == false                  { return .kemungkinanAman }  // 5
        return .perluDipastikan                                                 // 6
    }
}

// MARK: - Cara memastikan sendiri (Lapisan B)

struct KontakResmi {
    let merek: String
    let situs: String
    let telepon: String?
    let whatsapp: String?
    let catatan: String?
}

enum LapisanB {

    /// Semua nomor di bawah diambil dari situs resmi masing-masing perusahaan.
    /// Kalau sebuah merek tidak ada di sini, app WAJIB bilang tidak punya —
    /// tidak boleh mengarang. Lihat "Aturan saat ragu" di RUBRIK-SINYAL.md.
    static let daftar: [KontakResmi] = [
        .init(merek: "Indomaret", situs: "indomaret.co.id", telepon: "1500 280",
              whatsapp: "0811 1500 280", catatan: nil),
        .init(merek: "Alfamart", situs: "alfamart.co.id", telepon: "021-1500959",
              whatsapp: nil, catatan: "Pengumuman pemenang hanya lewat media sosial resmi Alfagift dan Alfamart."),
        .init(merek: "BCA", situs: "bca.co.id", telepon: "1500888",
              whatsapp: "08111500998",
              catatan: "Halo BCA adalah 1500888 tanpa awalan apa pun. Nomor seperti 021-1500888 dipastikan palsu."),
        .init(merek: "BRI", situs: "bri.co.id", telepon: "14017 / 1500017",
              whatsapp: "0812-12-14017", catatan: nil),
        .init(merek: "Mandiri", situs: "bankmandiri.co.id", telepon: "14000",
              whatsapp: "0811 84 14000", catatan: nil),
        .init(merek: "BNI", situs: "bni.co.id", telepon: nil, whatsapp: nil,
              catatan: "Informasi undian resmi hanya di bni.id/rejekiwondrbni atau aplikasi Wondr by BNI."),
        .init(merek: "Shopee", situs: "shopee.co.id", telepon: "+62 21 1500702",
              whatsapp: "+62 21 5093 3765", catatan: "Layanan resmi ada di dalam aplikasi Shopee."),
        .init(merek: "Tokopedia", situs: "tokopedia.com", telepon: nil, whatsapp: nil,
              catatan: "Tokopedia tidak punya nomor telepon publik. Siapa pun yang menelepon atau mengirim WhatsApp mengaku dari Tokopedia dipastikan palsu."),
        .init(merek: "Super Indo", situs: "superindo.co.id", telepon: nil, whatsapp: nil, catatan: nil),
        .init(merek: "BPD Bali", situs: "bpdbali.co.id", telepon: "1500-844", whatsapp: nil, catatan: nil),
    ]

    /// Merek yang namanya dicatut di pesan — kalau dikenali.
    static func cocokkan(_ teks: String) -> KontakResmi? {
        let n = teks.lowercased()
        return daftar.first { n.contains($0.merek.lowercased()) }
    }

    /// Kalimat yang tampil kalau mereknya tidak dikenali.
    /// Sengaja mengaku tidak tahu, bukan menebak.
    static let tidakDikenali =
        "Saya tidak punya nomor resmi perusahaan ini. Jangan pakai nomor yang ada di pesan tadi — " +
        "lihat di struk belanja Anda, atau ketik sendiri alamat situs resminya di browser."
}
