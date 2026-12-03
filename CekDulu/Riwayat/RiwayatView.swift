//
//  RiwayatView.swift
//  CekDulu — Bagian 3: yang menumpuk lintas waktu.
//
//  Daftar ini bukan log. Log cuma mencatat "pernah dicek, palsu" dan tidak
//  pernah dibuka lagi. Yang ditonjolkan di tiap baris adalah PRINSIP-nya —
//  pelajaran satu kalimat dari pemeriksaan itu. Inilah yang membuat
//  pemakaian ke-20 terasa beda dari pemakaian pertama.
//
//  Perhatikan tidak ada satu pun kalimat penjelasan yang dibaca dari disk.
//  Semuanya dihitung ulang lewat `baris.hasil`.
//
//  Bagian 4 (PolaRiwayat.swift) menambahkan lapisan di atasnya: bukan lagi
//  "apa yang pernah kucek", tapi "pola apa yang sudah kukenali".
//

import SwiftUI
import SwiftData

struct RiwayatView: View {

    /// Terbaru di atas. SwiftData yang mengurutkan, bukan kode di sini.
    @Query(sort: \Riwayat.dibuat, order: .reverse) private var riwayat: [Riwayat]
    @Environment(\.modelContext) private var lemari

    var body: some View {
        NavigationStack {
            Group {
                if riwayat.isEmpty { kosong } else { daftar }
            }
            .navigationTitle("Riwayat")
        }
    }

    // MARK: - Daftar

    private var daftar: some View {
        // Dihitung sekali di sini, bukan di dalam ForEach — tiap `hasil`
        // menjalankan ulang seluruh rubrik.
        let ringkasan = PolaRiwayat.ringkas(riwayat)

        return List {
            Section { hitungan(ringkasan) }

            if ringkasan.adaPola {
                Section {
                    ForEach(ringkasan.pola) { pola in barisPola(pola) }
                } header: {
                    Text("Pola yang sudah berulang")
                } footer: {
                    Text("Prinsip yang muncul lebih dari sekali. Ini yang paling berguna diingat — begitu Anda mengenalinya sendiri, Anda tidak perlu memeriksakannya lagi.")
                }
            }

            Section("Yang pernah diperiksa") {
                isiDaftar
            }
        }
        .listStyle(.insetGrouped)
    }

    // MARK: - Bagian 4: ringkasan & pola

    private func hitungan(_ ringkasan: RingkasanRiwayat) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("\(ringkasan.total) pesan sudah diperiksa")
                .font(.headline)

            ForEach(ringkasan.perVonis, id: \.vonis.judul) { baris in
                HStack(spacing: 8) {
                    Image(systemName: baris.vonis.ikon)
                        .foregroundStyle(baris.vonis.warna)
                    Text(baris.vonis.judul)
                    Spacer()
                    Text("\(baris.jumlah)")
                        .font(.body.weight(.semibold).monospacedDigit())
                }
                .font(.callout)
            }
        }
        .padding(.vertical, 4)
    }

    private func barisPola(_ pola: Pola) -> some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(pola.prinsip)
                    .font(.subheadline.weight(.semibold))
                Text("Muncul \(pola.jumlah) kali")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
        .listRowBackground(warnaPola(pola.bobot))
    }

    /// Penanda wajar tidak boleh dicat merah — itu justru pola yang menenangkan.
    private func warnaPola(_ bobot: Bobot) -> Color {
        switch bobot {
        case .merah:  return Color.red.opacity(0.08)
        case .kuning: return Color.orange.opacity(0.08)
        case .wajar:  return Color.green.opacity(0.08)
        }
    }

    // MARK: - Baris riwayat

    private var isiDaftar: some View {
        ForEach(riwayat) { baris in
                NavigationLink {
                    // Membuka baris lama tidak lagi berisiko membuat salinan:
                    // HasilView sudah tidak menyimpan apa pun.
                    HasilView(hasil: baris.hasil,
                              teksAsli: baris.teks,
                              keikutsertaan: baris.keikutsertaan,
                              diperiksaPada: baris.dibuat)
                } label: {
                    isi(baris)
                }
            }
        .onDelete(perform: hapus)
    }

    @ViewBuilder
    private func isi(_ baris: Riwayat) -> some View {
        let hasil = baris.hasil

        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: hasil.vonis.ikon)
                Text(hasil.vonis.judul)
                    .font(.headline)
                Spacer()
                Text(baris.dibuat, format: .dateTime.day().month().hour().minute())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .foregroundStyle(hasil.vonis.warna)

            // Pelajarannya, bukan vonisnya. Ini bagian yang menumpuk.
            if let prinsip = hasil.yangDijelaskan.first?.prinsip {
                Text(prinsip)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
            }

            Text(baris.teks)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            HStack(spacing: 10) {
                Label(baris.jalur.rawValue.capitalized, systemImage: baris.jalur.ikon)
                if baris.vonisBerubah {
                    // Rubriknya diperbaiki setelah baris ini dibuat. Ditandai,
                    // bukan disembunyikan — supaya perubahannya bisa dilihat.
                    Label("Dulu dinilai \"\(baris.vonisSaatItu)\"", systemImage: "arrow.triangle.2.circlepath")
                }
            }
            .font(.caption2)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }

    private var kosong: some View {
        ContentUnavailableView {
            Label("Belum ada yang diperiksa", systemImage: "clock.arrow.circlepath")
        } description: {
            Text("Setiap pesan yang Anda periksa akan tercatat di sini, lengkap dengan pelajarannya.")
        }
    }

    // MARK: - Tindakan

    private func hapus(_ indeks: IndexSet) {
        for i in indeks { lemari.delete(riwayat[i]) }
    }

}
