//
//  Model.swift
//  CekDulu — Hari 3
//
//  Bentuk data untuk mesin rubrik. Sumbernya RUBRIK-SINYAL.md;
//  kalau rubrik berubah, file ini dan RubrikSinyal.swift ikut berubah.
//

import Foundation

// MARK: - Jalur masuk

enum Jalur: String, CaseIterable {
    case pesan = "dari pesan"
    case email = "dari email"
    case screenshot = "dari screenshot"
}

// MARK: - Jawaban pengguna

/// Satu-satunya hal yang tidak bisa disimpulkan dari teks: apakah pengguna
/// memang ikut undian itu. S8 dan W4 bergantung penuh pada jawaban ini.
/// `.belumDitanya` sengaja jadi bawaan supaya diam kalau tidak dijawab —
/// menebak jawabannya lebih berbahaya daripada tidak bertanya.
enum Keikutsertaan {
    case belumDitanya
    case belumPernah   // menyalakan S8 (kuning)
    case pernah        // menyalakan W4 (wajar)
    case tidakYakin    // tidak menyalakan apa pun
}

// MARK: - Bobot sinyal

enum Bobot {
    case merah   // satu saja cukup untuk Berbahaya
    case kuning  // tidak memvonis sendirian
    case wajar   // penanda wajar, hanya menurunkan kecurigaan
}

// MARK: - Vonis

enum Vonis {
    case berbahaya
    case perluDipastikan
    case kemungkinanAman
    case bukanUndian
    /// Teksnya terlalu sedikit untuk bisa dinilai. Lihat MesinRubrik.
    case teksKurang

    var judul: String {
        switch self {
        case .berbahaya:        return "Berbahaya"
        case .perluDipastikan:  return "Perlu Dipastikan"
        case .kemungkinanAman:  return "Kemungkinan Aman"
        case .bukanUndian:      return "Bukan Pesan Undian"
        case .teksKurang:       return "Belum Bisa Diperiksa"
        }
    }

    /// Kalimat pembuka yang tampil di layar. Sengaja tanpa angka —
    /// vonis berangka tanpa penjelasan adalah kegagalan Nenek.
    var ringkasan: String {
        switch self {
        case .berbahaya:
            return "Pesan ini menunjukkan tanda bahaya yang jelas. Jangan lakukan apa pun dulu."
        case .perluDipastikan:
            return "Belum bisa dipastikan dari isi pesannya saja. Ini cara memastikannya sendiri."
        case .kemungkinanAman:
            return "Pesan ini tidak menunjukkan tanda bahaya. Tetap pastikan sendiri sebelum melakukan apa pun."
        case .bukanUndian:
            return "Pesan ini bukan tentang undian berhadiah. CekDulu hanya memeriksa pesan undian."
        case .teksKurang:
            return "Teks yang masuk terlalu sedikit untuk bisa dinilai. Kalau tadi dari foto, tulisannya mungkin kurang terbaca — coba foto ulang lebih dekat, atau tempel teksnya langsung."
        }
    }
}

// MARK: - Sinyal

struct Sinyal: Identifiable {
    let kode: String          // "S1"
    let nama: String
    let bobot: Bobot
    let prinsip: String       // satu kalimat yang bisa diingat Mama
    let penjelasan: String    // paragraf yang tampil di layar
    let langkah: [String]
    /// nil = berlaku di semua jalur. S14 hanya jalur email.
    let hanyaJalur: Set<Jalur>?
    let deteksi: (Pesan) -> Bool

    var id: String { kode }

    func berlaku(di jalur: Jalur) -> Bool {
        guard let hanyaJalur else { return true }
        return hanyaJalur.contains(jalur)
    }
}

// MARK: - Pesan yang diperiksa

struct Pesan {
    let asli: String
    let jalur: Jalur
    /// Jawaban pengguna atas pertanyaan S8.
    let keikutsertaan: Keikutsertaan

    /// Huruf kecil semua, spasi dirapikan. Dipakai untuk semua pencocokan.
    let normal: String
    /// Alamat email pengirim, kalau pesannya memuat baris "Dari: ..."
    let pengirim: String?

    init(_ teks: String, jalur: Jalur = .pesan,
         keikutsertaan: Keikutsertaan = .belumDitanya) {
        self.asli = teks
        self.jalur = jalur
        self.keikutsertaan = keikutsertaan
        self.normal = teks
            .lowercased()
            .replacingOccurrences(of: "\u{00A0}", with: " ")
            .replacingOccurrences(of: #"\s+"#, with: " ", options: .regularExpression)
        self.pengirim = Pesan.ambilPengirim(dari: teks)
    }

    private static func ambilPengirim(dari teks: String) -> String? {
        let pola = #"(?im)^\s*(?:dari|from)\s*:\s*.*?([A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,})"#
        guard let r = teks.range(of: pola, options: .regularExpression) else { return nil }
        let baris = String(teks[r])
        guard let e = baris.range(of: #"[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}"#,
                                  options: .regularExpression) else { return nil }
        return String(baris[e]).lowercased()
    }
}

// MARK: - Hasil pemeriksaan

struct Hasil {
    let vonis: Vonis
    let merah: [Sinyal]
    let kuning: [Sinyal]
    let wajar: [Sinyal]
    let jalur: Jalur

    /// Sinyal yang penjelasannya ditampilkan ke pengguna.
    ///
    /// Vonis "Berbahaya" bisa lahir dari tiga sinyal kuning tanpa satu pun sinyal
    /// merah. Kalau bagian ini hanya mengembalikan yang merah, layarnya menampilkan
    /// vonis tanpa alasan — persis kegagalan yang dialami Nenek, dan hal yang
    /// dilarang keras di RUBRIK-SINYAL.md. Jadi kalau merah kosong, kuninglah yang
    /// dijelaskan.
    var yangDijelaskan: [Sinyal] {
        switch vonis {
        case .berbahaya:       return merah.isEmpty ? kuning : merah
        case .perluDipastikan: return kuning
        // Vonis hijau tanpa kalimat adalah vonis tanpa alasan juga. Mama harus
        // bisa menjelaskan kenapa sebuah pesan AMAN, bukan cuma kenapa berbahaya —
        // itu separuh dari ukuran keberhasilan di PLAN.md.
        case .kemungkinanAman: return wajar
        // Dua vonis ini memang tidak menilai isi pesan, jadi tidak punya —
        // dan tidak boleh mengarang — alasan.
        case .bukanUndian:     return []
        case .teksKurang:      return []
        }
    }

    /// Benar kalau app sampai memvonis tanpa punya alasan untuk ditampilkan.
    /// Dipakai runner sebagai penjaga: ini tidak boleh terjadi.
    var vonisTanpaAlasan: Bool {
        vonis != .bukanUndian && vonis != .teksKurang && yangDijelaskan.isEmpty
    }

    var kodeSinyal: [String] {
        (merah + kuning).map(\.kode)
    }
}
