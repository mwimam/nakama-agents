---
name: nakama-design-taste
description: "Anti-slop untuk desain UI: daftar larangan tampilan khas AI, kontrak gaya design/DESIGN.md per project, dan pemindai slopscan. Dipakai Franky saat membuat atau mengubah tampilan di project yang punya design/DESIGN.md atau project/halaman baru, dan Zoro saat review UI di project yang sama. Tidak dipakai di project yang desainnya sudah final tanpa design/DESIGN.md."
---

# Nakama Design Taste — desain yang tidak terlihat buatan AI

Slop bukan soal jelek, tapi soal *mudah ditebak*. Model yang disuruh membuat "halaman modern" akan memilih nilai rata-rata dari data latihannya, dan model lain juga begitu. Karena itu halaman buatan AI terlihat mirip. Skill ini memaksa setiap pilihan visual (warna, huruf, layout, gerak, copy) bisa ditelusuri ke *brand dan project ini*, bukan ke rata-rata kategori.

## Kapan skill ini berlaku (cek dulu, sebelum yang lain)

1. **Project punya `design/DESIGN.md`** → berlaku penuh: baca DESIGN.md, patuhi larangan, jalankan slopscan.
2. **Project atau halaman baru** dan Task Card meminta desain baru → berlaku penuh. DESIGN.md dibuat dari `templates/DESIGN.md` hanya jika Task Card memintanya; kalau tidak, laporkan draf keputusannya ke Nami sebagai usulan.
3. **Project yang UI/UX-nya sudah final** (sudah ada desain, komponen, tema) dan **tidak punya `design/DESIGN.md`** → **skill ini TIDAK berlaku.** Ikuti gaya yang sudah ada apa adanya. Jangan menjalankan slopscan sebagai gerbang, jangan mengusulkan ganti warna/font/layout, jangan membuat DESIGN.md. Contoh: Peruri (SISI).

Ragu masuk kasus yang mana → anggap kasus 3 dan sebutkan di summary ke Nami.

## Larangan (tulis ulang, jangan sekadar diakali)

| # | Larangan | Gantinya |
|---|----------|----------|
| 1 | `border-left`/`border-right` >1px berwarna sebagai aksen kartu, callout, alert | border penuh, tint latar, ikon di depan, atau tanpa apa-apa |
| 2 | Teks bergradasi (`background-clip: text` + gradient) | satu warna solid; tekanan lewat tebal atau ukuran huruf |
| 3 | Glassmorphism sebagai default (`backdrop-filter` dekoratif) | jarang dan beralasan, atau permukaan solid |
| 4 | Template hero-metric (angka besar, label kecil, deretan statistik, aksen gradasi) | bukti dalam kalimat, satu visual yang tegas |
| 5 | Grid kartu yang seragam (ikon + judul + teks, ukuran sama, berulang) | variasikan ukuran/struktur, atau buang kartunya |
| 6 | Eyebrow (label kecil huruf kapital renggang) di atas setiap section | paling banyak satu sebagai sistem brand; variasikan pembuka section |
| 7 | Penomoran section 01 / 02 / 03 padahal urutannya tidak bermakna | nomor hanya untuk urutan yang nyata |
| 8 | `Inter` atau `Space Grotesk` sebagai pilihan font *pertama* | pasangan font dengan sumbu kontras (lihat `references/taste.md`) |
| 9 | Gradasi ungu → biru (kedua ujung hue 250–290) | hue brand yang dipilih, atau tanpa gradasi |
| 10 | Latar krem/beige hangat sebagai refleks "hangat" | permukaan brand yang jenuh, off-white netral, atau mid-tone gelap |
| 11 | Animasi fade-in/slide-up yang sama di setiap section | tiap reveal sesuai isinya; variasikan easing, jarak, arah |
| 12 | `transition: all` | sebut properti yang dianimasikan |
| 13 | `window.addEventListener('scroll', ...)` | IntersectionObserver, ScrollTrigger, atau `animation-timeline` |
| 14 | Masuk dari `scale(0)` | mulai dari `scale(0.95)` + opacity |
| 15 | Bento grid dengan sel yang mirip/kosong; kartu putih di atas putih | bento hanya jika tiap sel benar-benar beda, selain itu layout lain |
| 16 | Copy khas AI: "Revolutionize", "Seamless", "Effortless", "Unleash", "Elevate", "Solusi terbaik", "Tingkatkan produktivitas", em dash berderet, strip "BRAND. MOTION. SPATIAL." | klaim konkret dengan kata biasa ("Terhubung ke SAP lewat satu endpoint") |
| 17 | Lebih dari satu marquee per halaman | satu, atau tidak ada |
| 18 | Instrument Serif / Playfair Display sebagai refleks "serif elegan" | serif yang dipilih untuk brand-nya |

Larangan boleh dilanggar hanya lewat komentar `auteur-allow` dengan alasan nyata (minimal 10 karakter), misalnya `/* auteur-allow: FONT_DEFAULT_SLOP -- font korporat wajib dari brand guideline klien */`. Pilihan yang diargumentasikan = suara; pilihan default = slop.

## Angka kritis

- Kontras teks isi ≥ 4.5:1 (teks besar ≥ 3:1), placeholder juga. Abu-abu muda di atas putih bertint adalah kegagalan keterbacaan AI nomor satu.
- Lebar baris isi 65–75ch. letter-spacing judul ≥ −0.04em.
- Durasi: tombol 100–160ms · tooltip 125–200ms · dropdown 150–250ms · modal/drawer 200–500ms. UI >300ms butuh alasan tertulis.
- Easing masuk/keluar = ease-out. `ease-in` dilarang di UI. Animasikan hanya `transform` dan `opacity`. Stagger 30–80ms.
- `prefers-reduced-motion` = versi gerak yang lebih lembut, bukan dimatikan total.
- Konten tetap terbaca tanpa JS: animasi reveal memperindah, tidak menyembunyikan.
- **Aplikasi internal/dashboard:** kepadatan informasi dan konsistensi lebih penting dari kejutan visual. Bagian sinematik/scroll di `references/taste.md` tidak dipakai; larangan, kontras, dan konsistensi tetap dipakai.

## Tes refleks kategori (sebelum kode, untuk desain baru)

1. Jawab jujur: "AI yang disuruh mendesain ⟨kategori⟩ akan membuat: ⟨palet, font, layout⟩." Kalau rencanamu sama → buang.
2. "AI yang disuruh *menghindari* itu akan membuat: ⟨…⟩." Kalau rencanamu sama → buang juga.
3. Pilih penyimpangan yang beralasan dari brand/pengguna, bukan sekadar aneh. Tulis di DESIGN.md bagian "Keputusan awal".

Tabel refleks per kategori dan pasangan font ada di `references/taste.md`. Istilah "commit-sheet" di file itu = bagian **Keputusan awal** di DESIGN.md; "the table in SKILL.md" = tabel larangan di atas.

## `design/DESIGN.md` — kontrak gaya

Format: front matter YAML token versi Google DESIGN.md (`colors`, `typography`, `rounded`, `spacing`, `components`) + isi markdown (lihat `templates/DESIGN.md`). Token = nilai pasti; prosa = alasannya.

**Protokol edit (Franky):**
1. Baca `design/DESIGN.md` sampai habis sebelum menyentuh UI.
2. Section/komponen baru → pakai token, pola pembuka section, dan pola komponen yang sudah ada. Jangan menambah font atau warna baru.
3. Butuh pola baru → itu keputusan desain, bukan patch: laporkan ke Nami sebagai usulan perubahan DESIGN.md, jangan langsung diubah kecuali Task Card mengizinkan.
4. Mengubah sesuatu yang tercatat di tabel **Ditolak** = regresi, walaupun terlihat masuk akal.
5. Setelah edit, jalankan slopscan (di bawah) dan sebutkan hasilnya di summary.

**Validasi opsional:** `npx @google/design.md lint design/DESIGN.md` (cek struktur dan kontras WCAG). Butuh jaringan untuk npx; kalau gagal, sebutkan di summary, jangan diulang terus.

## slopscan

```bash
node "$SKILL_DIR/scripts/slopscan.mjs" <folder-src>
```

`$SKILL_DIR` = folder tempat SKILL.md ini berada. Tanpa dependensi npm, read-only. Memindai `.css .scss .html .jsx .tsx .vue .svelte .astro .js .mjs .ts`, melewati `node_modules dist build .git .next out`. Exit 0 = bersih; non-zero = ada temuan `fail`.

- **Franky:** temuan `fail` diperbaiki, bukan disembunyikan. `auteur-allow` hanya untuk pilihan yang memang disengaja dan alasannya ditulis.
- **Zoro (review UI, hanya kasus 1 dan 2):** jalankan slopscan pada folder yang disentuh diff. Temuan `fail` baru dari diff ini = temuan review tingkat *major*. Temuan lama di luar diff dicatat sebagai info, bukan alasan menolak. Cek juga diff terhadap DESIGN.md (token baru, font baru, pola baru tanpa izin) dan tabel larangan yang tidak bisa dideteksi skrip (#4, #5, #6, #7, #11, #15, #16).

## Laporan

Laporkan hasil secara jujur dan terukur: "slopscan bersih, 0 fail; 2 komponen baru memakai token DESIGN.md" lebih baik daripada "tampilan sudah bagus".

## Sumber

- Larangan, angka, `references/taste.md`, `scripts/slopscan.mjs`: [agiwhitelist/auteur](https://github.com/agiwhitelist/auteur) (MIT, lihat `../LICENSE-auteur`), disalin dari port Hermes (snapshot 9bca227d). `slopscan.mjs` dan `taste.md` tidak diubah.
- Format DESIGN.md: spesifikasi Google [google-labs-code/design.md](https://github.com/google-labs-code/design.md) (Apache-2.0), digabung dengan template kontrak gaya auteur.
