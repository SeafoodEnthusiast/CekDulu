// BahasaProbe.swift
// CekDulu
//  HARI 1 — probe darurat. Spike pertama gagal dengan
//  `unsupportedLanguageOrLocale`. File ini cuma untuk menjawab satu pertanyaan:
//  bagian mana yang ditolak — instruksi, teks pesan, atau locale device?
//  Boleh dibuang setelah jawabannya ketemu.
//

import SwiftUI
import FoundationModels

struct HasilProbe: Identifiable{
    let id = UUID()
    let nama: String
    let sukses: Bool
    let keterangan: String
    let durasi: TimeInterval
}

struct BahasaProbeView: View{
    @State private var hasil:
    [HasilProbe] = []
    @State private var jalan = false
    @State private var bahasaDidukung = ""
    
    private let pesanID = ContohPesan.palsu
    private let pesanEN = """
    CONGRATULATIONS! Your phone number has been selected as the WINNER of the \
    INDOMARET 2026 PRIZE DRAW for 1 unit TOYOTA AVANZA. PIN code: IND8842. \
    To process the prize contact Mr. Andi 0852-1177-9034 (WhatsApp). \
    Prize tax administration fee Rp 2,500,000 must be transferred first to \
    BCA account 8820114455 under the name ANDI SAPUTRA.
    """
    
    private let instruksiID = """
        Kamu membantu orang memeriksa pesan undian berhadiah. Jelaskan kenapa \
        pesan itu aman atau berbahaya dalam Bahasa Indonesia sederhana.
        """
        private let instruksiEN = """
        You help people check prize/lottery messages. Explain why the message is \
        safe or dangerous. Answer in simple Indonesian (Bahasa Indonesia).
        """
    
    var body: some View {
        NavigationStack{
            List{
                Section("Locale di dalam app"){
                    let cur = Locale.current
                    let didukung = SystemLanguageModel.default.supportedLanguages
                    Text("""
                    Locale.current: \(cur.identifier)
                    language: \(cur.language.maximalIdentifier)
                    preferred: \(Locale.preferredLanguages.joined(separator: ", "))
                    cocok dgn daftar? \(didukung.contains(cur.language) ? "YA" : "TIDAK")
                    availability: \(String(describing: SystemLanguageModel.default.availability))
                    """)
                    .font(.footnote.monospaced())
                    .textSelection(.enabled)
                }
                Section("Bahasa yang didukung model"){
                    Text(bahasaDidukung.isEmpty ? "..." : bahasaDidukung)
                        .font(.footnote.monospaced())
                        .textSelection(.enabled)
                }
                Section("Hasil probe"){
                    if jalan {HStack{ProgressView(); Text("Menjalankan...")}}
                    ForEach (hasil) {h in
                        VStack(alignment: .leading, spacing :4){
                            Label(h.nama, systemImage: h.sukses ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .foregroundStyle(h.sukses ? .green : .red)
                                .font(.headline)
                            Text(String(format: "%.1f detik", h.durasi))
                                .font(.caption).foregroundStyle(.secondary)
                            Text(h.keterangan)
                                .font(.caption.monospaced())
                                .lineLimit(6)
                                .textSelection(.enabled)
                        }
                        .padding(.vertical, 2)
                    }
                }
            }
            .navigationTitle("Bahasa Probe")
            .task{
                guard hasil.isEmpty else {return}
                await jalankan()
            }
        }
    }
    
    private func jalankan() async{
        jalan = true
        
        let didukung = SystemLanguageModel.default.supportedLanguages
            .map{ $0.maximalIdentifier}
            .sorted()
        bahasaDidukung = didukung.joined(separator: ", ")
        
        // A: semuanya Bahasa Indonesia (persis spike pertama)
        await coba("A. instruksi ID + pesan ID", instruksi: instruksiID, pesan: pesanID)
        // B: instruksi Inggris, pesan tetap Indonesia (skenario nyata CekDulu)
        await coba("B. instruksi EN + pesan ID", instruksi: instruksiEN, pesan: pesanID)
        // C: semuanya Inggris (kontrol — kalau ini pun gagal, masalahnya locale)
        await coba("C. instruksi EN + pesan EN", instruksi: instruksiEN, pesan: pesanEN)
        
        jalan = false
    }
    
    private func coba(_ nama: String, instruksi: String, pesan: String)async{
        let mulai = Date()
        do {
            let session = LanguageModelSession(instructions: instruksi)
            let response = try await session.respond(to: "Periksa pesan ini:\n\n\(pesan)")
            hasil.append(HasilProbe(
                nama: nama, sukses: true,
                keterangan: String(response.content.prefix(300)),
                durasi: Date().timeIntervalSince(mulai)))
        }
        catch{
            hasil.append(HasilProbe(
                nama: nama, sukses: false,
                keterangan: String(String(describing: error).prefix(200)),
                durasi: Date().timeIntervalSince(mulai)))
        }
    }
}

#Preview {
    BahasaProbeView()
}


