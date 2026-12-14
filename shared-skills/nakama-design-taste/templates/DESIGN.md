---
version: alpha
name: <NamaProject>
description: <Satu kalimat identitas visual — konkret, bukan "modern dan bersih".>
colors:
  # Nilai pasti. Hindari gradasi ungu→biru dan krem sebagai refleks "hangat".
  ink: "<#hex>"
  surface: "<#hex>"
  muted: "<#hex>"        # cek kontras ≥ 4.5:1 terhadap surface
  accent: "<#hex>"
  on-accent: "<#hex>"
typography:
  # Bukan Inter/Space Grotesk sebagai pilihan pertama, kecuali brand mewajibkan (tulis alasannya di "Ditolak"/"Larangan tambahan").
  h1:
    fontFamily: <Display>
    fontSize: <clamp/rem>
    fontWeight: <n>
    lineHeight: 1.05
    letterSpacing: "-0.02em"
  body-md:
    fontFamily: <Text>
    fontSize: 1rem
    lineHeight: 1.5
rounded:
  sm: <px>
  md: <px>
spacing:
  sm: <px>
  md: <px>
  lg: <px>
components:
  button-primary:
    backgroundColor: "{colors.accent}"
    textColor: "{colors.on-accent}"
    rounded: "{rounded.sm}"
    padding: <px>
---

# DESIGN — <NamaProject>

> Kontrak gaya. Dibaca di AWAL setiap perubahan UI. Pekerjaan baru yang bertentangan dengan file ini salah, walaupun terlihat bagus sendirian — konsistensi ADALAH desainnya. Ubah file ini dengan sengaja ketika sistemnya memang berkembang; jangan biarkan bergeser diam-diam.

## Overview

- **Satu rasa yang dituju:** <mis. "tenang seperti buku besar kantor pos">
- **Pengguna & konteks:** <siapa, perangkat apa, seberapa sering>
- **Jenis:** aplikasi internal/dashboard | landing/marketing | produk multi-layar

## Keputusan awal (dibuat sebelum kode)

1. **Refleks kategori orde-1** (yang akan dibuat AI biasa): <…> → ditolak.
2. **Refleks orde-2** (yang dibuat AI yang "menghindari" orde-1): <…> → ditolak.
3. **Arah yang dipilih dan alasannya dari brand/pengguna:** <…>
4. **Pasangan font dan sumbu kontrasnya:** <…>
5. **Tingkat komitmen warna:** restrained | committed | full | drenched — accent ±N% permukaan.
6. **Grid-break yang disengaja** (jika ada): <…>

## Colors

- Arti tiap peran warna (mis. "merah = status ditolak, tidak pernah dekoratif").
- Dilarang di project ini: <mis. gradasi sama sekali>.

## Typography

- **Display:** <keluarga, berat, di mana dipakai>
- **Text:** <ukuran, line-height, lebar baris>
- **Angka/mono:** <jika ada; tabel pakai tabular-nums?>
- Gaya teks baru harus berasal dari sistem ini — tidak ada font baru.

## Layout

- Sistem grid dan kepadatan (dashboard: rapat; marketing: lega).
- Pola pembuka section yang dipakai (daftar, dirotasi — jangan menambah eyebrow).

## Components

- Pola yang sudah ada (tabel, form, kartu, filter, modal) — pakai ulang sebelum membuat baru.
- State wajib per komponen: default, hover, focus-visible, disabled, loading, kosong, error.

## Motion

- Paling banyak 3 keluarga animasi, dengan nilai easing/durasi persisnya.
- Resep hover/press/focus (salin nilai yang sudah dipakai).

## Copy

- 2–3 kata sifat suara + satu contoh judul yang pas.
- Konvensi label tombol (mis. kata kerja: "Simpan", "Ajukan HPS").
- Kata terlarang: <tambahan selain daftar di skill>.

## Larangan tambahan & izin

- `auteur-allow` yang berlaku (aturan + alasan).
- Larangan khusus project ini.

## Ditolak — keputusan yang sudah punya riwayat

Semua di bawah ini pernah dicoba lalu dibuang, karena alasan yang tidak terlihat lagi di hasil akhir. Tanpa tabel ini, sesi berikutnya — atau model berikutnya — melihat "kesalahan", dengan yakin "memperbaikinya" ke jawaban yang jelas, dan memasukkan lagi masalah yang sudah pernah dibayar. Tulis barisnya saat menolak sesuatu, bukan di akhir.

| Yang dicoba | Kenapa kalah | Yang dipakai sekarang |
|---|---|---|
| <…> | <…> | <…> |

Di dalam kode juga: angka hasil tuning diberi alasannya — `--row-h: 36px; /* <36 teks status terpotong di 1366px */`.

## Protokol edit

1. Baca file ini sampai habis sebelum menyentuh UI.
2. Bagian baru → pakai token, pola pembuka section, dan keluarga animasi yang sudah ada.
3. Setelah edit: `node <skill>/scripts/slopscan.mjs <src>` dan cek tampilan yang berubah.
4. Butuh pola baru → ubah file ini dulu (itu keputusan desain, bukan patch).
5. Edit yang "memperbaiki" isi tabel Ditolak = regresi. Bantah di file ini dulu, baru ubah halamannya.
