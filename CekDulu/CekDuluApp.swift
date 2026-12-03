//
//  CekDuluApp.swift
//  CekDulu
//
//  Created by Alessandro Moreno Lawadinata on 04/09/26.
//

import SwiftUI
import SwiftData

@main
struct CekDuluApp: App {

    /// Tab "Uji Rubrik" tidak ikut tampil dalam pemakaian biasa.
    ///
    /// Isinya kode seperti "PS04 · S10,S11,S12" — berguna untuk memeriksa
    /// rubrik, tidak berguna untuk Mama. Dan tab yang tidak dimengerti bukan
    /// sekadar mubazir: ia menambah rasa takut salah pencet, persis hal yang
    /// app ini lawan.
    ///
    /// Runner-nya sendiri tidak dibuang — ia bukti QA. Bukanya lewat
    /// `-uji` di Xcode (Edit Scheme → Arguments), atau lewat ./jalankan-uji.sh
    /// dari terminal yang memberi angka yang sama tanpa membuka simulator.
    private static let mode = ProcessInfo.processInfo.arguments.contains("-uji")

    @State private var tab = 0

    var body: some Scene {
        WindowGroup {
            TabView(selection: $tab) {
                PeriksaView()
                    .tabItem { Label("Periksa", systemImage: "text.magnifyingglass") }
                    .tag(0)
                RiwayatView()
                    .tabItem { Label("Riwayat", systemImage: "clock.arrow.circlepath") }
                    .tag(1)
                if Self.mode {
                    RunnerView()
                        .tabItem { Label("Uji Rubrik", systemImage: "checklist") }
                        .tag(2)
                }
            }
            // Lemari arsipnya dipasang sekali di sini. Yang diminta adalah
            // TIPE-nya (akhiran .self), bukan sebuah objek — SwiftData yang
            // membuat dan membuka berkasnya sendiri di belakang layar.
            //
            // Karena dipasang di atas TabView, semua layar di bawahnya bisa
            // meminjam modelContext lewat @Environment tanpa dioper manual.
            .modelContainer(for: Riwayat.self)
        }
    }
}
