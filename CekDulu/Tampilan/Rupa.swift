//
//  Rupa.swift
//  CekDulu — bahasa visual bersama.
//
//  Warna dan ikon vonis dulu ditulis ulang di HasilView dan RiwayatView. Dua
//  salinan berarti dua tempat yang bisa berbeda diam-diam — dan warna vonis
//  bukan hiasan: merah dan hijau adalah bagian dari pesannya. Sekarang satu
//  sumber, dipakai bersama.
//

import SwiftUI

extension Vonis {

    var warna: Color {
        switch self {
        case .berbahaya:        return .red
        case .perluDipastikan:  return .orange
        case .kemungkinanAman:  return .green
        // Dua vonis di bawah tidak menilai isi pesan. Warnanya sengaja netral
        // supaya tidak terbaca sebagai penilaian — abu-abu tidak menenangkan
        // dan tidak menakuti.
        case .bukanUndian:      return .secondary
        case .teksKurang:       return .secondary
        }
    }

    var ikon: String {
        switch self {
        case .berbahaya:        return "exclamationmark.triangle.fill"
        case .perluDipastikan:  return "questionmark.circle.fill"
        case .kemungkinanAman:  return "checkmark.circle.fill"
        case .bukanUndian:      return "minus.circle.fill"
        case .teksKurang:       return "text.magnifyingglass"
        }
    }

    /// Vonis yang benar-benar menilai isi pesan. Yang tidak, tampil lebih tenang
    /// dan tanpa bagian "Kenapa".
    var menilaiIsi: Bool {
        self != .bukanUndian && self != .teksKurang
    }
}

extension Jalur {
    var ikon: String {
        switch self {
        case .pesan:      return "bubble.left.fill"
        case .email:      return "envelope.fill"
        case .screenshot: return "photo.fill"
        }
    }
}

// MARK: - Bentuk yang dipakai berulang

extension View {
    /// Kartu bersudut lembut dengan latar tipis. Dipakai untuk semua kotak isi
    /// supaya jarak dan sudutnya sama di seluruh app.
    func kartu(_ latar: Color = Color(.secondarySystemBackground)) -> some View {
        self
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(latar)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
