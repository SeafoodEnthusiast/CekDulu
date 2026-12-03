//
//  PeriksaView.swift
//  CekDulu — layar masukan.
//
//  Satu layar, satu tugas: memasukkan pesan. Hasilnya dibuka sebagai layar
//  tersendiri supaya vonisnya terbaca tanpa perlu digulir.
//
//  Tidak ada pemilih jalur di sini. Mama tidak seharusnya diminta memberi tahu
//  app bahwa pesannya "dari email" — app yang menentukan sendiri.
//

import SwiftUI
import PhotosUI
import SwiftData

struct PeriksaView: View {
    @State private var teks: String
    @State private var hasil: Hasil?
    @State private var tampilkanHasil = false
    @State private var dariGambar = false
    @State private var pilihanFoto: PhotosPickerItem?
    @State private var sedangMembaca = false
    @State private var pesanKesalahan: String?
    @State private var keikutsertaan: Keikutsertaan = .belumDitanya

    /// Tangan yang bisa memasukkan kertas ke lemari arsip. Dipasang sekali di
    /// CekDuluApp lewat .modelContainer, jadi tidak perlu dioper manual.
    @Environment(\.modelContext) private var lemari

    /// Baris riwayat untuk pesan yang sedang dilihat. Selama teksnya belum
    /// berganti, pemeriksaan ulang memperbarui baris ini alih-alih menambah.
    @State private var barisTerakhir: Riwayat?

    /// Teks contoh yang sedang dipakai, kalau ada. Dibandingkan apa adanya
    /// dengan isi kotak: begitu penggunanya mengubah satu huruf pun, teksnya
    /// tidak sama lagi dan pemeriksaan itu dihitung sungguhan.
    @State private var teksContoh: String?

    /// `-demo PS04` mengisi kolom dengan kasus itu saat app dibuka.
    init() {
        let arg = ProcessInfo.processInfo.arguments
        if let i = arg.firstIndex(of: "-demo"), i + 1 < arg.count,
           let kasus = TestSet.semua.first(where: { $0.kode == arg[i + 1] }) {
            _teks = State(initialValue: kasus.teks)
        } else {
            _teks = State(initialValue: "")
        }
    }

    private var kosong: Bool {
        teks.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Tempel pesan yang ingin diperiksa")
                        .font(.headline)

                    ZStack(alignment: .topLeading) {
                        TextEditor(text: $teks)
                            .font(.body)
                            .scrollContentBackground(.hidden)
                            .frame(minHeight: 170)
                            .padding(10)

                        // Petunjuk di kotak kosong. Kotak kosong tanpa petunjuk
                        // adalah tempat orang yang takut berhenti.
                        if kosong {
                            Text("Salin pesannya dari WhatsApp, SMS, atau email — lalu tempel di sini.")
                                .font(.body)
                                .foregroundStyle(.tertiary)
                                .padding(.horizontal, 15)
                                .padding(.vertical, 18)
                                .allowsHitTesting(false)
                        }
                    }
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                    tombolScreenshot

                    if let pesanKesalahan { kotakKesalahan(pesanKesalahan) }

                    if !kosong { pertanyaanIkut }

                    tombolPeriksa
                    contoh
                }
                .padding()
            }
            .navigationTitle("Cek Dulu")
            .navigationDestination(isPresented: $tampilkanHasil) {
                if let hasil {
                    HasilView(hasil: hasil, teksAsli: teks,
                              keikutsertaan: keikutsertaan)
                }
            }
            .task {
                if !teks.isEmpty && hasil == nil { periksa() }
            }
        }
    }

    // MARK: - Bagian

    private var tombolScreenshot: some View {
        PhotosPicker(selection: $pilihanFoto, matching: .images) {
            HStack(spacing: 8) {
                if sedangMembaca {
                    ProgressView()
                    Text("Membaca tulisan di gambar…")
                } else {
                    Image(systemName: "photo.on.rectangle")
                    Text("Ambil dari screenshot atau foto")
                }
            }
            .frame(maxWidth: .infinity, minHeight: 48)
        }
        .buttonStyle(.bordered)
        .disabled(sedangMembaca)
        .onChange(of: pilihanFoto) { _, baru in
            guard let baru else { return }
            Task { await bacaGambar(baru) }
        }
    }

    /// Pertanyaan S8/W4. Satu-satunya hal yang tidak bisa dibaca dari teks,
    /// jadi harus ditanyakan. Boleh dilewati: kalau tidak dijawab, kedua sinyal
    /// diam dan vonisnya ditentukan sinyal lain saja.
    private var pertanyaanIkut: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Apakah Anda pernah ikut undian ini?")
                .font(.headline)
            Text("Boleh dilewati kalau tidak yakin.")
                .font(.footnote)
                .foregroundStyle(.secondary)

            HStack(spacing: 8) {
                pilihan("Belum pernah", .belumPernah)
                pilihan("Pernah", .pernah)
                pilihan("Tidak yakin", .tidakYakin)
            }
        }
        .kartu()
    }

    @ViewBuilder
    private func pilihan(_ judul: String, _ nilai: Keikutsertaan) -> some View {
        if keikutsertaan == nilai {
            Button { pilih(nilai) } label: { labelPilihan(judul) }
                .buttonStyle(.borderedProminent)
        } else {
            Button { pilih(nilai) } label: { labelPilihan(judul) }
                .buttonStyle(.bordered)
        }
    }

    private func labelPilihan(_ judul: String) -> some View {
        Text(judul)
            .font(.callout)
            .frame(maxWidth: .infinity, minHeight: 44)
    }

    /// Ditekan lagi berarti dibatalkan — jawaban tidak boleh terkunci.
    private func pilih(_ nilai: Keikutsertaan) {
        keikutsertaan = (keikutsertaan == nilai) ? .belumDitanya : nilai
    }

    private var tombolPeriksa: some View {
        Button {
            periksa()
        } label: {
            Text("Periksa")
                .font(.title3.weight(.semibold))
                .frame(maxWidth: .infinity, minHeight: 56)
        }
        .buttonStyle(.borderedProminent)
        .disabled(kosong || sedangMembaca)
    }

    private var contoh: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Coba contoh")
                .font(.footnote)
                .foregroundStyle(.secondary)
            HStack(spacing: 8) {
                Button("Palsu") { pakaiContoh("PS04") }
                Button("Meragukan") { pakaiContoh("BP03") }
                Button("Asli") { pakaiContoh("PB-U4") }
            }
            .buttonStyle(.bordered)
            .font(.footnote)
        }
        .padding(.top, 8)
    }

    private func kotakKesalahan(_ pesan: String) -> some View {
        Label(pesan, systemImage: "exclamationmark.circle")
            .font(.callout)
            .kartu(Color.orange.opacity(0.12))
    }

    // MARK: - Tindakan

    private func periksa() {
        pesanKesalahan = nil
        let baru = MesinRubrik.periksa(teks, dariGambar: dariGambar,
                                       keikutsertaan: keikutsertaan)
        hasil = baru
        catat(baru)
        tampilkanHasil = true
    }

    // MARK: - Menyimpan ke riwayat

    /// Satu penekanan tombol Periksa = satu baris riwayat.
    ///
    /// Yang ditulis ke disk hanya bahan mentahnya. Penjelasan, prinsip, dan
    /// daftar langkah tidak ikut disimpan — semuanya lahir kembali lewat
    /// MesinRubrik setiap kali baris itu dibuka lagi.
    private func catat(_ hasil: Hasil) {
        let bersih = teks.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !bersih.isEmpty else { return }

        // Contoh tidak ikut tercatat.
        //
        // Riwayat gunanya membuktikan pemahaman tumbuh, dan bagian "Pola yang
        // sudah berulang" menghitung berapa kali sebuah prinsip muncul. Kalau
        // pesan contoh ikut dihitung, memperagakan app tiga kali sudah membuat
        // app melaporkan pemahaman yang tidak pernah terjadi.
        //
        // Hasilnya tetap tampil penuh — yang tidak terjadi hanya penulisannya
        // ke riwayat. Yang tersimpan murni pesan sungguhan: tempelan teks atau
        // hasil OCR.
        guard teks != teksContoh else { return }

        // Satu pesan = satu baris, selama teksnya belum berganti.
        //
        // Rekaman layar memperlihatkan satu pesan tercatat tiga kali. Penyebabnya
        // bukan penjaga yang gagal, tapi aturan yang salah: dulu mengganti jawaban
        // "pernah ikut undian" lalu menekan Periksa lagi dihitung sebagai
        // pemeriksaan baru. Padahal itu satu pesan yang sedang dipikirkan, bukan
        // tiga. Tiga baris membuat hitungan "Pola sudah muncul N kali"
        // menggelembung — melaporkan pemahaman yang tidak tumbuh.
        if let baris = barisTerakhir, !baris.isDeleted, baris.teks == teks {
            baris.perbarui(keikutsertaan: keikutsertaan, vonisSaatItu: hasil.vonis.judul)
        } else {
            let baris = Riwayat(teks: teks,
                                jalur: hasil.jalur,
                                keikutsertaan: keikutsertaan,
                                vonisSaatItu: hasil.vonis.judul)
            lemari.insert(baris)
            barisTerakhir = baris
        }

        // Autosave SwiftData saja tidak cukup: app yang ditutup sebelum autosave
        // sempat jalan kehilangan barisnya — terbukti waktu diuji, enam
        // pemeriksaan hanya menyisakan satu. Menyimpan satu baris itu murah.
        do {
            try lemari.save()
        } catch {
            // Vonis di layar tetap benar dan tetap berguna, jadi jangan ganggu
            // pengguna dengan peringatan teknis. Cukup terlihat saat pengujian.
            print("Riwayat gagal disimpan: \(error)")
        }
    }

    private func pakaiContoh(_ kode: String) {
        teks = TestSet.semua.first { $0.kode == kode }?.teks ?? ""
        teksContoh = teks
        dariGambar = false
        hasil = nil
        pesanKesalahan = nil
        keikutsertaan = .belumDitanya
        barisTerakhir = nil
    }

    private func bacaGambar(_ item: PhotosPickerItem) async {
        sedangMembaca = true
        pesanKesalahan = nil
        defer { sedangMembaca = false }
        do {
            guard let data = try await item.loadTransferable(type: Data.self) else {
                throw PembacaGambar.Kesalahan.gambarTidakTerbaca
            }
            // Teks hasil OCR sengaja ditampilkan dulu, tidak langsung dinilai —
            // supaya pengguna bisa melihat dan mengoreksi salah bacanya.
            teks = try await PembacaGambar.bacaTeks(dari: data)
            teksContoh = nil      // hasil OCR selalu pesan sungguhan
            dariGambar = true
        } catch {
            pesanKesalahan = error.localizedDescription
        }
    }
}

#Preview { PeriksaView() }
