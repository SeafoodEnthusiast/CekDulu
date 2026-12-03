//
//  PembacaGambar.swift
//  CekDulu — Hari 3 sore
//
//  Pintu masuk kedua: screenshot atau foto pesan → teks.
//  Hasilnya masuk ke MesinRubrik yang sama persis — satu pipa, tiga pintu masuk.
//  Tidak ada logika penilaian di sini.
//

import Foundation
import Vision
import ImageIO

enum PembacaGambar {

    enum Kesalahan: LocalizedError {
        case gambarTidakTerbaca
        case tidakAdaTeks

        var errorDescription: String? {
            switch self {
            case .gambarTidakTerbaca:
                return "Gambarnya tidak bisa dibuka. Coba pilih foto lain."
            case .tidakAdaTeks:
                return "Tidak ada tulisan yang terbaca di gambar ini. Coba screenshot yang lebih jelas, atau ketik ulang pesannya."
            }
        }
    }

    /// Bahasa pengenalan. Bahasa Indonesia dicoba dulu; kalau Vision tidak
    /// mendukungnya, jatuh ke Inggris — sama-sama huruf Latin, jadi hurufnya
    /// tetap terbaca meski koreksi katanya kurang pas.
    private static func bahasa(untuk permintaan: RecognizeTextRequest) -> [Locale.Language] {
        let inggris = Locale.Language(identifier: "en-US")
        let diinginkan = [Locale.Language(identifier: "id-ID"), inggris]
        let didukung = permintaan.supportedRecognitionLanguages
        let hasil = diinginkan.filter { didukung.contains($0) }
        return hasil.isEmpty ? [inggris] : hasil
    }

    /// Bahasa apa saja yang benar-benar dipakai — berguna untuk catatan QA.
    static var bahasaDipakai: [String] {
        bahasa(untuk: RecognizeTextRequest()).map(\.maximalIdentifier)
    }

    static func bacaTeks(dari data: Data) async throws -> String {
        guard let sumber = CGImageSourceCreateWithData(data as CFData, nil),
              let gambar = CGImageSourceCreateImageAtIndex(sumber, 0, nil) else {
            throw Kesalahan.gambarTidakTerbaca
        }
        return try await bacaTeks(dari: gambar)
    }

    static func bacaTeks(dari gambar: CGImage) async throws -> String {
        var permintaan = RecognizeTextRequest()
        permintaan.recognitionLevel = .accurate
        permintaan.usesLanguageCorrection = true
        permintaan.recognitionLanguages = bahasa(untuk: permintaan)

        let amatan = try await permintaan.perform(on: gambar)
        let baris = amatan.compactMap { $0.topCandidates(1).first?.string }
        let teks = baris.joined(separator: "\n").trimmingCharacters(in: .whitespacesAndNewlines)

        guard !teks.isEmpty else { throw Kesalahan.tidakAdaTeks }
        return teks
    }
}
