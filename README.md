# CekDulu

An explainable, on-device iOS application built in SwiftUI that helps non-technical users verify suspicious Indonesian lottery messages—from pasted text, emails, or screenshots—by explaining *why* a message is dangerous or needs verification rather than showing an opaque scam score.

## Problem

Fake lottery notifications in Indonesia have become polished enough to fool careful readers—clean grammar, official-looking watermarks, and familiar brand names like Indomaret, Alfamart, or BCA. This project started after my mother nearly fell for one and deleted it just in time.

User interviews with older family members revealed three constraints that shaped the entire product:

1. **Verdicts without reasons do not help.** Showing `"SCAM 91%"` leaves users dependent on the app; teaching a memorable *principle* (e.g., *"a legitimate bank already knows your card number"*) lets them spot new scams independently.
2. **Not every suspicious message is fake.** Legitimate retailers do run real lottery promotions, so the app cannot blindly label everything as a scam—it needs a middle state (*Needs Verification*) backed by official contact channels.
3. **Must run on everyday devices offline.** The app has to work on my mother's iPhone as-is, without requiring Apple Intelligence hardware, region changes, or cloud accounts.

## Technology Evaluation & Pivots

Before committing to the final architecture, two ML-based approaches were tested directly against real device and dataset constraints:

| Approach | What was tested | Outcome | Decision |
|---|---|---|---|
| **Apple Foundation Models** | 3-case controlled probe (`BahasaProbe.swift`) on a physical iPhone 17 across 5 variables (message language, app locale, Apple Intelligence toggle, AI language, device region) | Threw `unsupportedLanguageOrLocale`; `supportedLanguages` listed 23 locales—none for Indonesian (`id-ID`). Also excludes non–Apple Intelligence iPhones. | **Dropped as core engine**; kept availability probe as optional future hook |
| **Create ML Text Classifier** | Maximum Entropy classifier (`PendeteksiSMS.mlmodel`) trained on 1,143 public Indonesian SMS (`normal`, `promo`, `penipuan`) | ~93% accuracy on 20% holdout (229 SMS), dropping to **81%** on 31 real CekDulu cases (flagged 3/4 official corporate announcements as scams). Outputs probability only—zero explanation. | **Not used as sole engine**; retained as benchmark showing where ML complements rules |
| **Deterministic Signal Engine** | Pure Swift rubric (`Rubrik/`) with 15 risk signals, 5 legitimacy markers, and 10 curated official Indonesian brand contacts (`LapisanB`) | Runs offline on any iOS device, deterministic, traceable to exact rules, and pairs every verdict with human-readable principles and verification steps. | **Selected as core engine** |

## Approach

### Architecture

```
  Pasted Text / Email              Screenshot / Photo
          │                                │
          │                         PhotosPicker + Vision
          │                    (RecognizeTextRequest: id-ID, en-US)
          │                                │
          ▼                                ▼
┌──────────────────────────────────────────────────────────┐
│  MesinRubrik (Pure Swift — zero SwiftUI imports)         │
│  Auto-channel detection → Scope check (lottery only) →   │
│  15 risk signals (10 red, 5 yellow) + 5 normal markers → │
│  Verdict rules + Lapisan B official contact lookup       │
└───────────────────────────┬──────────────────────────────┘
                            │
              ┌─────────────┴─────────────┐
              ▼                           ▼
┌──────────────────────────┐  ┌────────────────────────────┐
│  HasilView (SwiftUI)     │  │  SwiftData (Riwayat)       │
│  Verdict → Principle &   │  │  Stores raw input + stable │
│  Why → How to Verify     │  │  enum strings; PolaRiwayat │
│                          │  │  tracks recurring patterns │
└──────────────────────────┘  └────────────────────────────┘
```

### Key Engineering Details

1. **UI-decoupled core (`Rubrik/` & `Uji/`).** Keeping all detection logic and test cases free of SwiftUI imports allows compiling and running the entire test suite headlessly from the terminal in seconds via `swiftc`, without booting the iOS Simulator.
2. **Nuanced, direction-aware rules.** Early keyword matching caused false positives on legitimate notices (e.g., official promos mentioning *"tax borne by winner"* or *"show KTP at the cashier"*). Signals were refined to check amplifiers (personal bank account / upfront payment) and data direction (sending credentials out vs. showing ID in person), with word-boundary matching.
3. **Safety-first verdict hierarchy.**
   - `≥ 1` red signal or `≥ 3` yellow signals → **Dangerous** (`Berbahaya`)
   - `1–2` yellow signals → **Needs Verification** (`Perlu Dipastikan`)
   - Clean text `< 12` words → **Insufficient Text** (`Belum Bisa Diperiksa`) — prevents blurry/partial OCR reads from falsely turning green
   - Clean text `≥ 12` words with legitimacy markers → **Likely Safe** (`Kemungkinan Aman`) — intentionally never claims *"Definitely Safe"*
   - Guarded by `vonisTanpaAlasan` so no verdict can ever be shown without an explanation.
4. **Unified 3-channel intake (`PembacaGambar.swift`).** Screenshots run through Apple Vision (`RecognizeTextRequest` preferring `id-Latn-ID` with `en-Latn-US` fallback) into the editable text box so users can review/correct OCR output before checking. Email headers (`Dari:`) are auto-detected without asking users to pick a mode manually.
5. **Forward-compatible SwiftData history (`Riwayat.swift`, `PolaRiwayat.swift`).** Persists only raw message inputs and stable string-encoded enums, recomputing verdicts and explanations live from the rubric. `PolaRiwayat` surfaces principles encountered `≥ 2` times so history builds pattern recognition instead of acting as a passive log.

## Results & QA

All automated checks run against 26 curated real-world cases (`TestSet.swift`, covering verified scams, ambiguous messages, official Indomaret/Alfamart/BCA/Mandiri notices, and out-of-scope phishing):

| Verification Suite | Command | Result |
|---|---|---|
| Headless text regression runner | `./jalankan-uji.sh` | **26/26 passed** · **0 false negatives** · **0 unexplained verdicts** |
| OCR cross-validation (PNG render → Vision OCR → Rubric) | `./jalankan-uji-ocr.sh` | **26/26 identical verdicts** (0 mismatches despite minor OCR typos like `1UNIT` → `IUNIT`) |
| Create ML MaxEnt benchmark (20% public holdout, 229 SMS) | `./jalankan-ml.sh` | **~93% accuracy** (scam precision 0.93 / recall 0.88) |
| Create ML MaxEnt on 31 CekDulu cases (`data-uji-gabungan.csv`) | Create ML app | **81% accuracy** (misclassified 3/4 official lottery notices as scams) |

**Real defects caught by the automated runner & visual inspection:**
- Substring collisions without word boundaries: `"kawasaki"` matched negation `"awas"`, `"Kempinski"` matched `"pin"`, and `"penipuan."` matched bank-account marker `"an."`—fixed via word-boundary matching.
- Official Indomaret WhatsApp number (`0811 1500 280`) triggered the personal-number signal—fixed by excluding registered `LapisanB` official contacts and requiring contact-solicitation verbs.
- Unexplained verdict bug: when the `≥ 3 yellow signals → Dangerous` rule fired on `PS04`, the UI rendered an empty explanation list because it originally displayed only red signals—fixed and locked down with the `vonisTanpaAlasan` QA assertion.

## Preview

<!-- Upload screenshots ke repo lalu sesuaikan nama filenya -->
<p align="center">
  <img src="CekDulu - Landing Page.jpeg" width="28%" alt="CekDulu Landing Page" />
  <img src="CekDulu - Output Page.jpeg" width="28%" alt="CekDulu Output Page" />
</p>

## Repository Structure

```
├── CekDulu.xcodeproj/               # Xcode project configuration
├── CekDulu/
│   ├── CekDuluApp.swift             # App entry point, TabView, SwiftData container, -uji mode
│   ├── Rubrik/                      # Pure Swift engine (no SwiftUI imports)
│   │   ├── Model.swift              # Signal, Verdict, Channel, and Input models
│   │   ├── Deteksi.swift            # Word-boundary and proximity matching utilities
│   │   ├── RubrikSinyal.swift       # 15 risk signals + 5 legitimacy markers
│   │   └── MesinRubrik.swift        # Verdict rules + Lapisan B official brand contacts
│   ├── Masukan/
│   │   └── PembacaGambar.swift      # Vision RecognizeTextRequest OCR wrapper (id-ID / en-US)
│   ├── Riwayat/
│   │   ├── Riwayat.swift            # SwiftData @Model with recomputed rubric results
│   │   ├── PolaRiwayat.swift        # Recurring principle & verdict summary engine
│   │   └── RiwayatView.swift        # History & learned-patterns view
│   ├── Tampilan/
│   │   ├── PeriksaView.swift        # Main input screen (paste text / PhotosPicker OCR)
│   │   ├── HasilView.swift          # Verdict, principles, steps, and official verification UI
│   │   ├── RunnerView.swift         # In-app QA test runner (enabled via -uji flag)
│   │   └── Rupa.swift               # Shared styling modifiers
│   ├── Uji/
│   │   └── TestSet.swift            # 26 curated test cases + verification runner
│   └── Spike/
│       ├── FoundationModelsSpike.swift  # Day 1 Foundation Models prototype
│       └── BahasaProbe.swift            # 3-case controlled language probe
├── Alat/
│   ├── main.swift                   # Headless CLI regression runner
│   ├── ocr/main.swift               # Headless PNG-to-Vision OCR cross-validation runner
│   └── ml/                          # Create ML MaxEnt training/eval scripts, CSVs, and .mlmodel
├── jalankan-uji.sh                  # Run 26-case text regression suite via swiftc
├── jalankan-uji-ocr.sh              # Run 26-case OCR cross-validation suite
├── jalankan-ml.sh                   # Train & evaluate Create ML baseline
├── PLAN.md                          # Project north star & 7-day plan
├── RUBRIK-SINYAL.md                 # Full signal specification & interview principles
├── TEST-SET.md                      # Documented 27-case test corpus with provenance
├── CATATAN-HARI-1.md                # Foundation Models empirical investigation log
└── CATATAN-HARI-3.md                # Rubric engineering & OCR cross-validation log
```

## Running Locally

Requires macOS and Xcode.

```bash
git clone https://github.com/SeafoodEnthusiast/CekDulu.git
cd CekDulu
open CekDulu.xcodeproj
```

Press `⌘R` in Xcode to run on an iOS Simulator or physical iPhone. Launch arguments supported in Xcode Scheme (`Edit Scheme → Arguments`):
- `-uji` — reveals the hidden **Uji Rubrik** QA tab
- `-demo PS03` — pre-fills a test case for quick demonstrations

**Headless CLI QA & ML benchmark (no simulator required):**

```bash
./jalankan-uji.sh      # 26-case rubric regression suite (~2s)
./jalankan-uji-ocr.sh  # 26-case rendered PNG → Vision OCR consistency check (~1m)
./jalankan-ml.sh       # Train & evaluate Create ML Maximum Entropy baseline
```

## Notes on Some Decisions

Every major design decision in CekDulu followed one test: *can this rule be explained to my mother in one sentence without mentioning the test set?* When an uppercase-only filter on obfuscated digits (`S12`) looked like a clean way to spare Alfamart's `"Se7uju"` promo name, I deleted it anyway because *"only when uppercase"* is overfitting to the test set, not a principle a human can use.

I also moved SwiftData saving out of `HasilView.onAppear` and into the submit action in `PeriksaView`. Persisting on view appearance couples side effects to SwiftUI's view lifecycle rather than user intent, and breaks when the same screen re-renders.

Looking back at this project, these are the things I would change first:

- **Combine the rule engine with the Create ML classifier as a secondary fallback.** On 7 unseen raw SMS messages outside the test set, the MaxEnt classifier caught heavily obfuscated spam (like `Ad'a s'a-l'd'o`) that keyword rules missed (`6/6` vs. `3/6`). Using ML only to escalate uncertain messages to *"Needs Verification"*—never to emit an unexplained verdict—would capture the best of both worlds.
- **Integrate `S8` / `W4` participation prompt cleanly into the main flow.** Whether the user actually entered the lottery cannot be inferred from text alone, so surfacing a single-tap follow-up question in the main flow would sharpen borderline verdicts.
- **Migrate the CLI runner to Swift Testing / `XCTest` with GitHub Actions.** The custom `swiftc` runner was fast for solo iteration, but standardizing on `XCTest` would integrate directly with Xcode Test Plans and CI.
- **Move `LapisanB` official brand contacts into a versioned JSON resource.** Decoupling the brand directory from compiled Swift code makes adding or auditing official hotline numbers safer without touching logic files.
- **Remove duplicate spike files at the root of `CekDulu/`.** `FoundationModelsSpike.swift` and `BahasaProbe.swift` exist both at the root and under `Spike/` as Day 1 artifacts and should be consolidated.

## Tech Stack

Swift · SwiftUI · Vision · SwiftData · Create ML · Foundation Models (evaluated) · Xcode

## Context

Built solo in 2 weeks as Challenge 6 (North Star Challenge) at the Apple Developer Academy @ BINUS, Tangerang, September 2026.

Alessandro Moreno Lawadinata
[LinkedIn](https://www.linkedin.com/in/alessandro-moreno-lawadinata/) · [GitHub](https://github.com/SeafoodEnthusiast)
