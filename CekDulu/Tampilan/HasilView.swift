//
//  HasilView.swift
//  CekDulu — layar hasil.
//
//  Vonis di paling atas supaya terbaca tanpa digulir. Yang paling menonjol
//  setelahnya adalah PRINSIP, bukan nama sinyalnya — pelajaran dari Aunt 2:
//  satu prinsip yang dimengerti mengalahkan sepuluh aturan yang dihafal.
//

import SwiftUI

struct HasilView: View {
    let hasil: Hasil
    let teksAsli: String
    /// Jawaban S8. Tidak bisa dibaca ulang dari `hasil`, padahal ikut menentukan
    /// vonis — jadi harus dioper ke sini supaya baris riwayatnya jujur.
    let keikutsertaan: Keikutsertaan
    /// Diisi hanya saat layar ini dibuka dari daftar riwayat. Tanpa tanggalnya,
    /// baris lama terbaca seolah baru diperiksa barusan.
    var diperiksaPada: Date? = nil

    @Environment(\.dismiss) private var tutup

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                vonis
                if !hasil.yangDijelaskan.isEmpty { kenapa }
                if hasil.vonis.menilaiIsi { caraMemastikan }
                keterangan
                tombolKembali
            }
            .padding()
        }
        .navigationTitle("Hasil")
        .navigationBarTitleDisplayMode(.inline)
    }

    // CATATAN — kenapa layar ini tidak menyimpan ke riwayat.
    //
    // Dulu penyimpanan dilakukan di .onAppear layar ini, dengan penjaga @State
    // supaya tidak dobel. Itu tempat yang salah: .onAppear terikat pada
    // MUNCULNYA LAYAR, bukan pada TINDAKAN PENGGUNA, dan satu layar bisa muncul
    // berkali-kali untuk satu tindakan. Penjaga @State-nya pun ikut lenyap tiap
    // kali SwiftUI membuat ulang layar ini, jadi ia menjaga hal yang salah.
    //
    // Catatan kejujuran: waktu memindahkannya, dugaan awalnya adalah penjaga itu
    // benar-benar gagal. Pengujian belakangan membuktikan dugaan itu keliru —
    // baris berulang di rekaman layar ternyata lahir dari mengganti jawaban S8
    // lalu memeriksa lagi, bukan dari onAppear yang berjalan dua kali.
    // Pemindahan ini tetap benar sebagai rancangan, tapi bukan karena alasan
    // yang tertulis pertama kali.
    //
    // Penyimpanan sekarang ada di PeriksaView, tepat saat tombol Periksa
    // ditekan. Efek samping menempel pada tindakan, bukan pada tampilan.

    // MARK: - Vonis

    private var vonis: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Image(systemName: hasil.vonis.ikon)
                    .font(.title.weight(.semibold))
                Text(hasil.vonis.judul)
                    .font(.largeTitle.weight(.bold))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .foregroundStyle(hasil.vonis.warna)

            Text(hasil.vonis.ringkasan)
                .font(.title3)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .kartu(hasil.vonis.warna.opacity(0.12))
    }

    // MARK: - Kenapa

    private var kenapa: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(judulKenapa)
                .font(.title2.weight(.semibold))

            ForEach(hasil.yangDijelaskan) { sinyal in
                VStack(alignment: .leading, spacing: 12) {
                    Text(sinyal.prinsip)
                        .font(.title3.weight(.bold))

                    Text(sinyal.penjelasan)
                        .font(.body)

                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(sinyal.langkah, id: \.self) { langkah in
                            Label(langkah, systemImage: "checkmark.circle.fill")
                                .font(.callout)
                        }
                    }
                    .foregroundStyle(hasil.vonis.warna)
                }
                .kartu(hasil.vonis.warna.opacity(0.10))
            }
        }
    }

    /// Untuk vonis hijau, yang dijelaskan adalah penanda wajar — jadi judulnya
    /// tidak boleh berbunyi seolah sedang menerangkan bahaya.
    private var judulKenapa: String {
        hasil.vonis == .kemungkinanAman ? "Kenapa belum ada tanda bahaya" : "Kenapa"
    }

    // MARK: - Cara memastikan sendiri

    private var caraMemastikan: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Cara memastikan sendiri")
                .font(.title2.weight(.semibold))

            VStack(alignment: .leading, spacing: 10) {
                if let kontak = LapisanB.cocokkan(teksAsli) {
                    Text("Pesan ini menyebut nama **\(kontak.merek)**. Hubungi lewat kontak resminya — bukan lewat nomor yang ada di pesan tadi.")
                        .font(.body)

                    if let t = kontak.telepon {
                        Label(t, systemImage: "phone.fill").font(.body.weight(.semibold))
                    }
                    if let w = kontak.whatsapp {
                        Label(w, systemImage: "message.fill").font(.body.weight(.semibold))
                    }
                    Label(kontak.situs, systemImage: "globe").font(.body.weight(.semibold))

                    if let c = kontak.catatan {
                        Text(c).font(.callout).foregroundStyle(.secondary)
                    }
                } else {
                    Text(LapisanB.tidakDikenali).font(.body)
                }
            }
            .kartu()
        }
    }

    // MARK: - Keterangan

    private var keterangan: some View {
        VStack(alignment: .leading, spacing: 6) {
            // Label sumber — keterangan, bukan pilihan. Pengguna tidak bisa salah pilih
            // karena tidak pernah diminta memilih.
            Label(hasil.jalur.rawValue.capitalized, systemImage: hasil.jalur.ikon)
                .font(.footnote)

            if let diperiksaPada {
                Label {
                    Text("Diperiksa \(diperiksaPada, format: .dateTime.day().month(.wide).year().hour().minute())")
                } icon: {
                    Image(systemName: "clock")
                }
                .font(.footnote)
            }

            Text("CekDulu tidak membuka link atau file, dan tidak menghubungi perusahaan mana pun. Yang dinilai adalah isi pesannya.")
                .font(.footnote)
        }
        .foregroundStyle(.secondary)
    }

    private var tombolKembali: some View {
        Button {
            tutup()
        } label: {
            Text("Periksa pesan lain")
                .font(.body.weight(.semibold))
                .frame(maxWidth: .infinity, minHeight: 50)
        }
        .buttonStyle(.bordered)
    }

}
