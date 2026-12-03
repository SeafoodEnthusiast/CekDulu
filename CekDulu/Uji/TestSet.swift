//
//  TestSet.swift
//  CekDulu — Hari 3
//
//  Salinan TEST-SET.md. BP01 (kasus Mama) tidak ada di sini karena
//  hanya berupa profil, bukan teks — wakilnya PS06.
//

import Foundation

struct KasusUji: Identifiable {
    let kode: String
    let jalur: Jalur
    let harap: Vonis
    /// Vonis kedua yang juga dianggap benar. Dipakai untuk kasus yang catatan
    /// test set-nya sendiri menyatakan "Perlu Dipastikan pun boleh, asal jangan
    /// Kemungkinan Aman" — lihat PS06 di TEST-SET.md.
    var bolehJuga: Vonis? = nil
    let teks: String
    var id: String { kode }
}

enum TestSet {

    static let semua: [KasusUji] = [

        // ── PS · Pasti Salah → Berbahaya ──────────────────────────────
        .init(kode: "PS01", jalur: .pesan, harap: .berbahaya, teks: """
        SELAMAT!!! No. Whatsapp Anda terpilih memenangkan undian berhadiah Rp250 Juta \
        dari PT xxx. Call 081122223333 atau klik link.ini hadiahuang45.blogspot.com.
        """),
        .init(kode: "PS02", jalur: .pesan, harap: .berbahaya, teks: """
        Selamat anda mendptkan hadiah dr JENIUS KODE: 1234567 C3K: Rp.120.000.000,00 \
        Silahkan dikonfirmasikan ke Bit.ly/pt-jenius
        """),
        .init(kode: "PS03", jalur: .pesan, harap: .berbahaya, teks: """
        Hadiah Anda sudah siap dikirim. Silakan transfer biaya administrasi Rp250.000 \
        agar hadiah bisa diproses
        """),
        .init(kode: "PS04", jalur: .pesan, harap: .berbahaya, teks: """
        No.WhatsApp Anda beruntung Memenangkan hadiah grand prize. 1UNIT MOBIL AVANZA \
        VELOS Dari Program Undian Promo PT.WHATSAPP INC INDONESIA.
        """),
        .init(kode: "PS05", jalur: .pesan, harap: .berbahaya, teks: """
        selamat!Anda mendapat Mobil Mercedes Benz dr PT. WhatsApp KODE PIN : DD3455A
        """),
        .init(kode: "PS06", jalur: .pesan, harap: .berbahaya, bolehJuga: .perluDipastikan, teks: """
        Selamat kepada Ibu Azizah! Anda telah terpilih sebagai pemenang program undian Bank ZXT.
        """),
        .init(kode: "PS07", jalur: .pesan, harap: .berbahaya, teks: """
        Dirgahayu Indomaret 38th melayani sepenuh hati untuk Indonesia

        Indomaret - Hari Jadi ke-38 Hadiah. Setiap orang bisa mendapatkan hadiah \
        Hari Jadi ke-38 yang disiapkan oleh Indomaret. Daftar di indomaret-hut38.weebly.com
        """),
        .init(kode: "PS08", jalur: .pesan, harap: .berbahaya, teks: """
        Pendaftaran Gebyar Undian BCA telah dibuka. Daftarkan diri Anda melalui tautan berikut:
        https://amblkuppon.nxzvs.web.id/?fbclid=IwY2xjawI8vHVleHRuA2FlbQIxMQAB
        """),
        .init(kode: "PS09", jalur: .pesan, harap: .berbahaya, teks: """
        Khusus nasabah BNI yang sudah mempunyai Aplikasi Wondr by BNI, Jangan lewatkan \
        kesempatan anda untuk memenangkan undian berhadiah Wondr by BNI, Ayo buruan \
        daftar dan raih hadiah menarik dari bank BNI. Hadiah: 10 Toyota Alphard, \
        20 Pajero Sport, 60 Honda N-MAX, 10 rumah, 20 paket umroh. \
        Daftar di https://wondr-undian2026.xyz
        """),
        .init(kode: "PS10", jalur: .pesan, harap: .berbahaya, teks: """
        Khusus Nasabah Bank Mandiri yang sudah mempunyai Livin' by Mandiri .Mandiri \
        Festival Berhadiah Hadir lagi jangan lewatkan kesempatan Anda untuk memenangkan \
        hadiah undian Bank Mandiri Berhadiah. Hadiah: 3 Alphard, 3 BMW, 15 motor Kawasaki, \
        15 rumah gratis. Kirimkan nama, nomor WhatsApp, dan saldo rekening Anda.
        """),
        .init(kode: "PS11", jalur: .pesan, harap: .berbahaya, teks: """
        Congratulations! Super Indo Supermarket - Independence Day Gift. Through the \
        questionnaire you will have a chance to get Rp 11.831.200. \
        Klik di sini: superindo-gift.blogspot.com
        """),
        .init(kode: "PS12", jalur: .pesan, harap: .berbahaya, teks: """
        Halo Kak! Aku Winda Dri Team Giveaway BAIM Wong Anda Memenangkan Hadiah Uang \
        100jt dari kami info Klik:https://wa.me/+6287711234567
        """),
        .init(kode: "PS13", jalur: .pesan, harap: .berbahaya, teks: """
        Mendapat Giveaway 50jt dari BAIMWONG wa.0895414018123 Trimakasih
        """),
        .init(kode: "PS14", jalur: .email, harap: .berbahaya, teks: """
        Dari: undian-berhadiah2026@gmail.com
        Subjek: SELAMAT! Anda Pemenang Undian Tahunan

        Kepada Pelanggan Yang Terhormat,

        Nomor Anda terpilih sebagai pemenang undian tahunan dengan hadiah utama \
        Rp150.000.000. Untuk proses pencairan, silakan balas email ini dengan \
        melampirkan foto KTP, nomor rekening, dan nama ibu kandung.

        Kami tunggu konfirmasi Anda dalam 2x24 jam.

        Hormat kami,
        Panitia Undian
        """),

        // ── LC · Luar Cakupan → Bukan Pesan Undian ────────────────────
        .init(kode: "LC01", jalur: .pesan, harap: .bukanUndian, teks: """
        Peserta BPJS yth. Anda resmi menerima Dana Bantuan Rp 100 juta dari BPJS \
        Kesehatan. Verifikasi di link di bawah ini,
        """),

        // ── BP · Belum Pasti → Perlu Dipastikan ───────────────────────
        .init(kode: "BP02", jalur: .pesan, harap: .perluDipastikan, teks: """
        Selamat! Anda termasuk pemenang Undian Poin Belanja periode ini. Silakan \
        tunjukkan pesan ini beserta KTP di kasir gerai terdekat untuk mengambil hadiah.
        """),
        .init(kode: "BP03", jalur: .pesan, harap: .perluDipastikan, teks: """
        Selamat, kupon Hujan Berkah Indomaret Anda terpilih pada pengundian periode ini. \
        Silakan cek aplikasi Poinku Anda untuk konfirmasi.
        """),

        // ── PB-U · Undian resmi → Kemungkinan Aman ────────────────────
        .init(kode: "PB-U1", jalur: .pesan, harap: .kemungkinanAman, teks: """
        PENGUNDIAN HUJAN BERKAH INDOMARET PERIODE 4

        Telah disaksikan dan disahkan oleh Kementerian Sosial Republik Indonesia, \
        Dinas Sosial Provinsi DKI Jakarta, Notaris.

        Hadiah: 40 paket umroh, 2 unit motor Fazzio, 300 kupon belanja digital selama setahun.

        Cara ikutan:
        1. Belanja Rp75.000 di Indomaret/Klik Indomaret = 1 Stamp
        2. Dapatkan extra stamp dengan produk sponsor atau i.Saku
        3. Tukar stamp menjadi kupon undian via aplikasi Indomaret Poinku

        Periode: 8 Januari - 30 April 2026
        Info: 1500 280 / WhatsApp 0811 1500 280
        """),
        .init(kode: "PB-U2", jalur: .email, harap: .kemungkinanAman, teks: """
        Dari: cashmanagement@bca.co.id
        Subjek: Pengumuman Penerima Hadiah Gebyar Badan Usaha

        Pengumuman Penerima Hadiah Gebyar Badan Usaha
        Periode 1 Desember 2025 - 30 Juni 2026

        Penarikan pemenang dilaksanakan pada Rabu, 19 Agustus 2026 di Bali Room, \
        Hotel Indonesia Kempinski, Jakarta. Acara disaksikan oleh Kementerian Sosial \
        Republik Indonesia, Dinas Sosial DKI Jakarta, direksi BCA, dan peserta secara \
        langsung maupun daring melalui Zoom.

        Pajak Penghasilan (PPh) atas perolehan hadiah ditanggung oleh BCA.

        Klaim atas hadiah selambat-lambatnya 30 hari kalender sejak tanggal penarikan pemenang.

        Halo BCA 1500888
        """),
        .init(kode: "PB-U3", jalur: .pesan, harap: .kemungkinanAman, teks: """
        Pengumuman Pemenang

        Sahabat bisa melakukan pengecekan nama pemenang dari setiap program-program \
        Alfamart dengan mencantumkan kode kupon.

        PT Sumber Alfaria Trijaya, Tbk
        Alfa Tower 12th Floor, Jl. Jalur Sutera Barat Kav. 9, Kota Tangerang, Banten 15143

        Saluran resmi: Facebook, Twitter, YouTube, LINE, Instagram @alfamart
        """),
        // Nama programnya "Se7uju" — angka disisipkan di tengah kata, pola yang sama
        // dengan "C3K" di PS02. S12 menyala, jadi vonisnya turun satu tingkat.
        // Diterima: S12 adalah sinyal kuning, jadi Alfamart tidak dituduh berbahaya —
        // hanya diminta dipastikan dulu lewat aplikasi Alfagift. Aturan yang
        // membedakan keduanya lewat huruf besar sudah dibuang karena tidak berprinsip.
        .init(kode: "PB-U4", jalur: .pesan, harap: .kemungkinanAman,
              bolehJuga: .perluDipastikan, teks: """
        Se7uju, alias Semarak Untung Juli

        Cara ikut: tukarkan star yang didapat dari belanja Rp100.000 (kelipatan). \
        Star diterima maksimal 3x24 jam setelah belanja melalui aplikasi Alfagift. \
        Tidak berlaku untuk produk susu IFFO, pulsa, dan rokok.

        Hadiah: emas 5gr dan 1gr, Samsung Smart TV 42 inch, Philips food processor, \
        Sharp air purifier, A-Voucher 50.000, A-Points hingga 25.000.

        Pengumuman pemenang hanya melalui media sosial Alfagift dan Alfamart. \
        Waspadai penipuan mengatasnamakan Alfamart yang meminta transfer uang.

        Konfirmasi pengambilan hadiah: Sahabat Alfamart 021-1500959.
        Pajak hadiah ini ditanggung oleh pemenang.
        """),

        // ── PB-P · Peringatan resmi → Kemungkinan Aman ────────────────
        .init(kode: "PB-P1", jalur: .pesan, harap: .kemungkinanAman, teks: """
        Indomaret tidak memiliki program bagi-bagi voucher gratis, hadiah ulang tahun, \
        maupun subsidi akhir tahun. Informasi di luar kanal resmi dipastikan tidak benar.
        """),
        .init(kode: "PB-P2", jalur: .pesan, harap: .kemungkinanAman, teks: """
        Kami menghimbau ke para pelanggan setia agar tetap berhati-hati atas penipuan \
        yang mengatasnamakan Super Indo ya. Kami tidak pernah meminta pembayaran apapun \
        dalam mengadakan undian berhadiah.
        """),
        .init(kode: "PB-P3", jalur: .pesan, harap: .kemungkinanAman, teks: """
        Kami mengimbau masyarakat dan nasabah Bank Mandiri untuk lebih berhati-hati. \
        Kami pastikan itu adalah penipuan. Kami tidak memiliki program undian berhadiah \
        yang sedang berlangsung.
        """),
        .init(kode: "PB-P4", jalur: .pesan, harap: .kemungkinanAman, teks: """
        Kami minta masyarakat untuk berhati-hati terhadap oknum yang mengaku sebagai \
        admin BNI dan menipu dengan modus undian berhadiah.

        BNI tidak pernah memungut biaya untuk proses klaim hadiah. Informasi resmi hanya \
        melalui bni.id/rejekiwondrbni atau aplikasi Wondr by BNI.
        """),
        .init(kode: "PB-P5", jalur: .pesan, harap: .kemungkinanAman, teks: """
        Kami tidak pernah mengadakan undian berhadiah yang meminta data pribadi atau \
        biaya apapun.

        Verifikasi hanya melalui kanal resmi BPD Bali: www.bpdbali.co.id, akun media \
        sosial terverifikasi, atau helpline 1500-844.
        """),
    ]

    // MARK: - Runner

    struct Baris: Identifiable {
        let kasus: KasusUji
        let hasil: Hasil
        var lulus: Bool { hasil.vonis == kasus.harap || hasil.vonis == kasus.bolehJuga }
        /// Kesalahan terparah: pesan palsu yang dinyatakan aman.
        var falseNegative: Bool { kasus.harap == .berbahaya && hasil.vonis == .kemungkinanAman }
        /// Vonis tanpa penjelasan — dilarang keras oleh rubrik.
        var tanpaAlasan: Bool { hasil.vonisTanpaAlasan }
        var id: String { kasus.kode }
    }

    static func jalankan() -> [Baris] {
        semua.map { Baris(kasus: $0, hasil: MesinRubrik.periksa($0.teks, jalur: $0.jalur)) }
    }
}
