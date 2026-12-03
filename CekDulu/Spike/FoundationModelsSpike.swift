// FoundationModelsSpike.swift
// CekDulu
// Membuktikan Foundation Models nyala dan bisa menjelaskan "kenapa"
// Untuk satu pesan undian, bisa dibuang setelah hari ketiga

import SwiftUI
import FoundationModels

// Contoh pesan buat spike

enum ContohPesan{
    static let palsu = """
    SELAMAT! No. HP Anda terpilih sbg PEMENANG UNDIAN INDOMARET 2026 \
    hadiah 1 unit MOBIL AVANZA. Kode PIN: IND8842. Utk proses hadiah \
    hub. Bpk. Andi 0852-1177-9034 (WA). Biaya administrasi pajak hadiah \
    Rp 2.500.000 ditransfer dulu ke rek BCA 8820114455 a/n ANDI SAPUTRA. \
    Info: www.indomaret-undian2026.blogspot.com
    """
    
    static let mungkinAsli = """
    Pelanggan Yth, program Undian Poin Belanja Indomaret periode Agustus \
    telah diumumkan. Cek daftar pemenang di indomaret.co.id atau aplikasi \
    Klik Indomaret. Indomaret tidak memungut biaya apa pun untuk pengambilan hadiah.
    """
}

// Prompt sederhana untuk day 1 (Prompt Engineering akan dilakukan di hari ke 4)

private let instruksi = """
Kamu membantu orang Indonesia berusia 48+ yang tidak paham teknologi \ 
untuk memeriksa pesan undian berhadiah.

Aturan:
- Jawab dalam Bahasa Indonesia yang sederhana, seperti menjelaskan ke ibu sendiri.
- JANGAN cuma memberi vonis. Yang paling penting adalah MENJELASKAN KENAPA.
- Kalau kamu tidak yakin, katakan tidak yakin. JANGAN MENEBAK.
- Jangan pernah mengarang nomor telepon, alamat web, atau nama orang.

Jawab dengan tiga bagian ini, persis judulnya:

PENILAIAN:
(satu kalimat: Berbahaya / Perlu Dipastikan / Kemungkinan Aman)

KENAPA:
(2-4 poin, tiap poin menunjuk bagian pesan yang jadi alasannya)

LANGKAH:
(2-3 langkah yang bisa dia lakukan sendiri untuk memastikan)
"""

// Spike View

struct FoundationModelsSpikeView: View {
    @State private var teks = ContohPesan.palsu
    @State private var hasil = ""
    @State private var sedangJalan = false
    @State private var durasi: TimeInterval?
    @State private var error: String?
    
    private let model =
    SystemLanguageModel.default
    
    var body: some View{
        NavigationStack {
            Form {
                Section("Status model"){
                    statusView
                }
                Section("Pesan yang diperiksa"){
                    TextEditor(text: $teks)
                        .frame(minHeight: 140)
                        .font(.body)
                    HStack{
                        Button("Contoh palsu") {teks = ContohPesan.palsu }
                        Spacer()
                        Button("Contoh mungkin asli") {teks = ContohPesan.mungkinAsli}
                    }
                    .buttonStyle(.bordered)
                    .font(.footnote)
                }
                Section{
                    Button {
                        Task {await periksa() }
                    }
                    label: {
                        HStack{
                            if sedangJalan { ProgressView().padding(.trailing,4)}
                            Text(sedangJalan ? "Sedang Diperiksa...." : "Cek Dulu")
                        }
                        .frame(maxWidth:.infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(sedangJalan || model.availability != .available)
                }
                if let error {
                    Section("Error"){
                        Text(error).foregroundStyle(.red).font(.callout)
                    }
                }
                
                if !hasil.isEmpty {
                    Section(durasi.map {"Hasil (\(String(format: "%.1f", $0))detik)" } ?? "Hasil"){
                        Text(hasil)
                            .font(.body)
                            .textSelection(.enabled)
                    }
                }
            }
            .navigationTitle("Spike Day 1")
            .task{
                // Spike : Jalan sekali otomatis supaya gampang dilihat hasilnya.
                guard hasil.isEmpty, !sedangJalan, model.availability == .available else {return}
                await periksa()
            }
        }
    }
    
    @ViewBuilder
    private var statusView: some View {
        switch model.availability {
        case .available:
            Label("Foundation Models siap", systemImage: "checkmark.circle.fill")
                .foregroundStyle(.green)
        case .unavailable(.deviceNotEligible):
            Label("Foundation Models tidak tersedia", systemImage: "exclamationmark.circle.fill")
                .foregroundStyle(.red)
        case .unavailable(.appleIntelligenceNotEnabled):
            Label("Nyalakan Apple Intelligence di Settings", systemImage: "exclamationmark.circle.fill")
                .foregroundStyle(.orange)
        case .unavailable(.modelNotReady):
            Label("Foundation Models masih diunduh, tunggu sebentar", systemImage: "arrow.down.circle")
                .foregroundStyle(.gray)
        case .unavailable(let alasan):
            Label("Tidak Tersedia: \(String(describing: alasan))", systemImage: "xmark.octagon.fill")
                .foregroundStyle(.red)
        }
    }
    
    private func periksa() async {
        sedangJalan = true
        error = nil
        hasil = ""
        durasi = nil
        let mulai = Date()
        
        do {
            let session = LanguageModelSession(instructions: instruksi)
            let response = try await session.respond(to: "Periksa pesan ini:\n\n\(teks)")
            hasil = response.content
            durasi = Date().timeIntervalSince(mulai)
        }
        catch{
            self.error = String(describing: error)
        }
        sedangJalan = false
    }
}

#Preview {
    FoundationModelsSpikeView()
}
