//
//  RunnerView.swift
//  CekDulu — Hari 3
//
//  Runner sederhana untuk menjalankan seluruh test set sekaligus.
//  Bukan XCTest — sesuai PLAN.md. Dipakai serius di Hari 6.
//

import SwiftUI

struct RunnerView: View {
    private let baris = TestSet.jalankan()

    private var lulus: Int { baris.filter(\.lulus).count }
    private var falseNegative: [TestSet.Baris] { baris.filter(\.falseNegative) }
    private var tanpaAlasan: [TestSet.Baris] { baris.filter(\.tanpaAlasan) }

    var body: some View {
        NavigationStack {
            List {
                Section("Ringkasan") {
                    LabeledContent("Lulus", value: "\(lulus) / \(baris.count)")
                    LabeledContent("False negative") {
                        Text("\(falseNegative.count)")
                            .foregroundStyle(falseNegative.isEmpty ? Color.green : Color.red)
                            .fontWeight(.bold)
                    }
                    LabeledContent("Vonis tanpa alasan") {
                        Text("\(tanpaAlasan.count)")
                            .foregroundStyle(tanpaAlasan.isEmpty ? Color.green : Color.red)
                            .fontWeight(.bold)
                    }
                }

                Section("Hasil per kasus") {
                    ForEach(baris) { b in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: b.lulus ? "checkmark.circle.fill" : "xmark.circle.fill")
                                    .foregroundStyle(b.lulus ? Color.green : Color.red)
                                Text(b.kasus.kode).font(.headline)
                                if b.falseNegative {
                                    Text("FALSE NEGATIVE")
                                        .font(.caption2.bold())
                                        .padding(.horizontal, 6).padding(.vertical, 2)
                                        .background(.red).foregroundStyle(.white)
                                        .clipShape(Capsule())
                                }
                            }
                            Text("harap: \(b.kasus.harap.judul)  ·  dapat: \(b.hasil.vonis.judul)")
                                .font(.caption)
                                .foregroundStyle(b.lulus ? Color.secondary : Color.red)
                            if !b.hasil.kodeSinyal.isEmpty {
                                Text("sinyal: " + b.hasil.kodeSinyal.joined(separator: ", "))
                                    .font(.caption.monospaced())
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 2)
                    }
                }
            }
            .navigationTitle("Uji Rubrik")
        }
    }
}

#Preview { RunnerView() }
