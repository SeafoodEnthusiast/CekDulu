//
//  PolaRiwayat.swift
//  CekDulu — Bagian 4: dari tumpukan jadi pola.
//
//  Bagian 3 membuat daftarnya. Tapi daftar sepanjang apa pun tetap cuma daftar:
//  dua puluh baris "Berbahaya, Berbahaya, Perlu Dipastikan" tidak mengajari
//  apa-apa, dan tidak akan pernah dibuka lagi.
//
//  Yang mengajari adalah kalimat seperti "prinsip ini sudah muncul 4 kali".
//  Di titik itu riwayat berhenti jadi catatan dan mulai jadi pengenalan pola —
//  dan pengenalan pola itulah yang menurunkan ketergantungan.
//
//  Berkas ini sengaja tidak memuat SwiftUI. Isinya perhitungan murni, jadi bisa
//  dijalankan runner tanpa membuka layar.
//

import Foundation

/// Satu prinsip yang sudah berulang, beserta berapa kali munculnya.
struct Pola: Identifiable {
    let kode: String        // "S1"
    let prinsip: String
    let bobot: Bobot
    let jumlah: Int

    var id: String { kode }
}

/// Bacaan menyeluruh atas seluruh riwayat.
struct RingkasanRiwayat {
    let total: Int
    /// Hanya vonis yang benar-benar pernah muncul, urut dari yang paling gawat.
    let perVonis: [(vonis: Vonis, jumlah: Int)]
    /// Prinsip yang muncul lebih dari sekali, urut dari yang paling sering.
    let pola: [Pola]

    var adaPola: Bool { !pola.isEmpty }
}

enum PolaRiwayat {

    /// Sebuah prinsip baru layak disebut "pola" setelah muncul dua kali.
    ///
    /// Sekali itu kejadian, dua kali itu pola. Ambang yang lebih tinggi membuat
    /// bagian ini kosong terus di minggu-minggu pertama — padahal justru di
    /// situlah pengenalan polanya paling perlu mulai tumbuh.
    static let ambangPola = 2

    /// Urutan tampil: yang paling gawat lebih dulu. Vonis bukan CaseIterable,
    /// dan urutan deklarasinya bukan urutan yang mau ditampilkan.
    private static let urutanVonis: [Vonis] = [
        .berbahaya, .perluDipastikan, .kemungkinanAman, .bukanUndian, .teksKurang
    ]

    /// `hasil` tiap baris dihitung ulang lewat MesinRubrik, jadi cukup mahal.
    /// Di sini dihitung SEKALI lalu dipakai bersama untuk kedua ringkasan.
    static func ringkas(_ riwayat: [Riwayat]) -> RingkasanRiwayat {
        let semua = riwayat.map(\.hasil)

        var hitungVonis: [Vonis: Int] = [:]
        for h in semua { hitungVonis[h.vonis, default: 0] += 1 }

        let perVonis = urutanVonis.compactMap { v -> (Vonis, Int)? in
            guard let n = hitungVonis[v], n > 0 else { return nil }
            return (v, n)
        }

        return RingkasanRiwayat(total: riwayat.count,
                                perVonis: perVonis,
                                pola: polaDari(semua))
    }

    /// Yang dihitung adalah sinyal yang DIJELASKAN ke pengguna, bukan semua
    /// sinyal yang menyala.
    ///
    /// Alasannya: pola yang tidak pernah Mama baca penjelasannya bukan pelajaran
    /// yang dia punya. Menghitungnya akan melaporkan pertumbuhan yang tidak
    /// pernah benar-benar terjadi — dan angka yang menyanjung diri sendiri
    /// adalah hal terakhir yang boleh ada di app ini.
    private static func polaDari(_ semua: [Hasil]) -> [Pola] {
        var jumlah: [String: Int] = [:]
        var contoh: [String: Sinyal] = [:]

        for hasil in semua {
            // Satu pesan menghitung satu kali untuk tiap sinyal, walaupun
            // sinyal yang sama bisa muncul di beberapa tempat dalam pesan itu.
            for sinyal in hasil.yangDijelaskan {
                jumlah[sinyal.kode, default: 0] += 1
                contoh[sinyal.kode] = sinyal
            }
        }

        return jumlah
            .filter { $0.value >= ambangPola }
            .compactMap { kode, n -> Pola? in
                guard let s = contoh[kode] else { return nil }
                return Pola(kode: kode, prinsip: s.prinsip, bobot: s.bobot, jumlah: n)
            }
            // Urutan kode dipakai sebagai pemutus seri supaya daftarnya tidak
            // berubah-ubah sendiri tiap kali layar digambar ulang (Dictionary
            // tidak punya urutan).
            .sorted { ($0.jumlah, $1.kode) > ($1.jumlah, $0.kode) }
    }
}
