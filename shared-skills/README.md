# shared-skills

Skill engineering yang dipakai kru Nakama di **semua mesin** (Claude Code, Hermes, dan mesin lain yang membaca format `SKILL.md`).
Satu sumber, dibagikan oleh installer:

- Claude Code: `claude-code/install.sh` membuat symlink ke `<workspace>/.claude/skills/`.
- Hermes: `install.sh` menambahkan folder ini ke `skills.external_dirs` (profile utama, `franky`, dan `zoro`).

Semua nama memakai awalan `nakama-` supaya tidak bentrok dengan skill bawaan Hermes yang bernama sama.

## Skill per peran

| Peran | Skill |
|---|---|
| Nami | `nakama-spec-driven-development`, `nakama-interview-me`, `nakama-planning-and-task-breakdown` |
| Robin (analis) | `nakama-systematic-debugging` |
| Franky | `nakama-incremental-implementation`, `nakama-test-driven-development`, `nakama-systematic-debugging`, `nakama-receiving-code-review`, `nakama-ui-ux` (tugas UI), `nakama-antislop*` mode during + `nakama-design-taste` (project dengan `design/DESIGN.md` atau desain baru) |
| Zoro | `nakama-code-review-and-quality`, `nakama-doubt-driven-development`, `nakama-verification-before-completion`, `nakama-ui-ux` (review UI), `nakama-antislop*` mode after + `nakama-design-taste` (review UI, project dengan `design/DESIGN.md`) |

Aturan keras di file peran (Task Card, read-only Zoro, worktree, progress.md milik Nami) selalu menang atas isi skill.

## Asal

| Skill | Sumber | Perubahan |
|---|---|---|
| spec-driven-development, interview-me, planning-and-task-breakdown, incremental-implementation, code-review-and-quality, doubt-driven-development | Paket engineering bawaan Hermes (`~/.hermes/skills/engineering`), salinan 2026-12-04 | Nama diberi awalan `nakama-` |
| test-driven-development | Paket engineering Hermes | Ditambah bagian "The Iron Law", "Verify RED", dan tabel red flags dari Superpowers |
| systematic-debugging, receiving-code-review, verification-before-completion | [obra/superpowers](https://github.com/obra/superpowers) commit `22f0b46` (v7.0.2), lisensi MIT, lihat `LICENSE-superpowers` | Awalan `superpowers:` diganti `nakama-`, "your human partner" diganti "Nami" |
| ui-ux-pro-max → `nakama-ui-ux` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill), disalin dari salinan terpasang di Hermes (2026-12-04), lisensi MIT, lihat `LICENSE-ui-ux-pro-max` | Ditambah bagian "Aturan Nakama" (path skrip lewat `$SKILL_DIR` supaya jalan di semua mesin, `--design-system` hanya untuk proyek baru, `--persist` hanya atas perintah Task Card); folder `scripts/tests` tidak disalin |
| auteur → `nakama-design-taste` | [agiwhitelist/auteur](https://github.com/agiwhitelist/auteur) (snapshot 9bca227d, via port Hermes, 2026-12-14), lisensi MIT, lihat `LICENSE-auteur`; format DESIGN.md dari [google-labs-code/design.md](https://github.com/google-labs-code/design.md) | Hanya `scripts/slopscan.mjs` dan `references/taste.md` (tidak diubah), plus template DESIGN.md gabungan token Google + kontrak gaya auteur. Aturan anti-slop diserahkan ke `nakama-antislop`; skill ini memberi arah desain dan pemindai otomatis |
| anti-slop → `nakama-antislop`, `nakama-antislop-ui`, `-copywriting`, `-human`, `-layoutmobile`, `-code` | [miqdadbadjuber/anti-slop](https://github.com/miqdadbadjuber/anti-slop) v4.1.1 (commit 823aa67, 2026-12-14), lisensi MIT, lihat `LICENSE-antislop` | Isi tidak diubah selain nama skill (awalan `nakama-`), catatan cakupan di description, dan bagian "Aturan Nakama": hanya untuk project dengan `design/DESIGN.md` atau desain baru (bukan Peruri), mode dari Task Card (Franky `during`, Zoro `after`), tidak bertanya langsung ke pengguna, tanpa `settings.json`/`npx antislop-ai`. `antislop-pixel` tidak disalin |

## Sengaja tidak diambil

Dari Superpowers: `subagent-driven-development`, `executing-plans`, `dispatching-parallel-agents`, `using-git-worktrees`, `using-superpowers`, `brainstorming`, `writing-plans`, `requesting-code-review`.
Semuanya mengatur koordinasi agen atau terikat ke alur subagent Claude, dan itu sudah tugas Nami.

## Update

Sesekali bandingkan dengan sumber aslinya. Untuk Superpowers: clone `obra/superpowers`, `diff -r` dengan folder skill di sini, lalu bawa perubahan yang relevan secara manual.
