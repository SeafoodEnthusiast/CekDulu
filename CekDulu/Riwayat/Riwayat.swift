//
//  Riwayat.swift
//  CekDulu — Bagian 1 dari 4: bentuk datanya.
//
//  KERANGKA. Isinya masih TODO — dikerjakan Alessandro.
//
//  Aturan yang dipakai di sini:
//    Simpan yang TIDAK BISA dihitung ulang.
//    Jangan simpan yang BISA dihitung ulang.
//
//  Teks pesan Mama tidak bisa dihitung ulang → wajib disimpan.
//  Kalimat penjelasan S1 sudah ada di RubrikSinyal.swift → jangan disimpan.
//

import Foundation
import SwiftData


@Model
final class Riwayat {
    
    // MARK: - Yang disimpan ke disk
    
    // TODO 1: Teks pesan yang diperiksa.
    //         Tipe: String.
    var teks: String
    
    // TODO 2: Kapan diperiksa.
    //         Tipe: Date. Dipakai untuk mengurutkan daftar riwayat.
    var dibuat: Date
    // TODO 3: Jalur masuknya (pesan / email / screenshot).
    //         Simpan sebagai String, bukan sebagai enum Jalur.
    //         Alasannya dijelaskan di catatan bawah berkas ini.
    var jalurMentah: String
    // TODO 4: Jawaban pengguna atas pertanyaan S8.
    //         Simpan sebagai String juga, alasannya sama.
    var keikutsertaanMentah: String
    // TODO 5: Vonis yang TAMPIL waktu itu, sebagai String — misalnya "Berbahaya".
    //         Ini satu-satunya hal di sini yang sebenarnya bisa dihitung ulang.
    //         Sengaja tetap disimpan supaya app bisa tahu kalau vonisnya berubah
    //         setelah rubriknya diperbaiki. Kalau kamu merasa ini berlebihan,
    //         hapus saja — riwayat tetap jalan tanpa ini.
    
    var vonisSaatItu: String
    
    var vonisBerubah: Bool {
        hasil.vonis.judul != vonisSaatItu
    }
    
    // MARK: - Awalan
    
    // TODO 6: init yang menerima kelima hal di atas.
    //         Untuk @Model, semua properti harus terisi di sini —
    //         tidak boleh ada yang dibiarkan kosong.
    init(teks: String, dibuat: Date = .now, jalur: Jalur,
     keikutsertaan: Keikutsertaan, vonisSaatItu: String){
        self.teks = teks
        self.dibuat = dibuat
        self.jalurMentah = jalur.rawValue
        self.keikutsertaanMentah = Riwayat.keString(keikutsertaan)
        self.vonisSaatItu = vonisSaatItu
    }
    // MARK: - Yang DIHITUNG ULANG, bukan disimpan
    
    // TODO 7: computed property `jalur: Jalur`
    //         Mengubah String yang tersimpan kembali menjadi enum Jalur.
    //         Ingat: Jalur adalah enum String, jadi Jalur(rawValue:) bisa dipakai.
    //         Hasilnya optional — putuskan sendiri mau pakai apa kalau gagal.
    var jalur: Jalur{
        Jalur.init(rawValue: jalurMentah) ?? .pesan
    }
    
    // TODO 8: computed property `keikutsertaan: Keikutsertaan`
    //         Sama seperti di atas, TAPI Keikutsertaan tidak punya rawValue.
    //         Jadi kamu harus memetakannya sendiri dengan switch.
    //         Petunjuk: berarti saat menyimpan pun kamu yang menentukan
    //         string apa yang dipakai untuk tiap kasus. Pilih yang stabil —
    //         string ini akan terbaca lagi berbulan-bulan kemudian.
    var keikutsertaan: Keikutsertaan{
        switch keikutsertaanMentah{
        case "pernah":       return .pernah
        case "belumPernah":  return .belumPernah
        case "tidakYakin":   return .tidakYakin
        default:             return .belumDitanya
        }
    }
    
    /// Memeriksa ulang pesan yang sama — misalnya sesudah mengubah jawaban S8 —
    /// memperbarui baris ini, bukan menambah baris baru. Satu pesan yang sedang
    /// dipikirkan adalah satu pemeriksaan, walaupun ditekan beberapa kali.
    func perbarui(keikutsertaan: Keikutsertaan, vonisSaatItu: String) {
        self.keikutsertaanMentah = Riwayat.keString(keikutsertaan)
        self.vonisSaatItu = vonisSaatItu
        self.dibuat = .now
    }

    private static func keString(_ k: Keikutsertaan) -> String{
        switch k {
        case .pernah:       return "pernah"
        case .belumPernah:  return "belumPernah"
        case .tidakYakin:   return "tidakYakin"
        case .belumDitanya: return "belumDitanya"
        }
    }
    // TODO 9: computed property `hasil: Hasil`
    //         Panggil MesinRubrik.periksa dengan teks, jalur, dan keikutsertaan
    //         yang tersimpan. Inilah sebabnya penjelasan S1 tidak perlu ditulis
    //         ke disk: dia lahir kembali dari sini setiap kali dibuka.
    var hasil: Hasil {
        MesinRubrik.periksa(teks, jalur: jalur, keikutsertaan: keikutsertaan)
    }
    
}
//
//  CATATAN — kenapa enum disimpan sebagai String
//
//  SwiftData sebenarnya bisa menyimpan enum, tapi hanya kalau enum itu Codable.
//  Jalur bisa dibuat Codable dengan mudah; Keikutsertaan tidak punya rawValue
//  sama sekali, jadi butuh kerja tambahan.
//
//  Alasan yang lebih penting: kalau suatu hari kamu menghapus atau mengganti
//  nama sebuah case, semua baris lama di disk yang memakai case itu jadi tidak
//  terbaca. Dengan String, baris lama tetap terbaca — paling-paling ada satu
//  string yang tidak kamu kenali lagi, dan itu bisa kamu tangani sendiri di
//  TODO 7 dan 8.
//
//  Ini pola yang umum dipakai: bentuk di disk sengaja dibuat lebih longgar
//  daripada bentuk di kode.
//

//
//  BAGIAN 2 — kodenya TIDAK di berkas ini. SUDAH SELESAI.
//
//  Berkas ini cuma menentukan BENTUK datanya. Yang memasang lemari arsip dan
//  yang memasukkan kertas ke dalamnya ada di layar, bukan di model:
//
//    CekDuluApp.swift          .modelContainer(for: Riwayat.self)
//    Tampilan/HasilView.swift  @Environment(\.modelContext) private var lemari
//    Tampilan/HasilView.swift  simpan()
//    Tampilan/HasilView.swift  .onAppear + penjaga sudahDisimpan
//
//  BAGIAN 3 — Riwayat/RiwayatView.swift. Membaca lewat @Query, dan menampilkan
//  PRINSIP tiap baris, bukan cuma vonisnya.
//
//  BAGIAN 4 — Riwayat/PolaRiwayat.swift. Menghitung mana prinsip yang sudah
//  berulang, supaya riwayat berhenti jadi daftar dan mulai jadi pengenalan pola.
//
