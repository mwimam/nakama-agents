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
| Franky | `nakama-incremental-implementation`, `nakama-test-driven-development`, `nakama-systematic-debugging`, `nakama-receiving-code-review` |
| Zoro | `nakama-code-review-and-quality`, `nakama-doubt-driven-development`, `nakama-verification-before-completion` |

Aturan keras di file peran (Task Card, read-only Zoro, worktree, progress.md milik Nami) selalu menang atas isi skill.

## Asal

| Skill | Sumber | Perubahan |
|---|---|---|
| spec-driven-development, interview-me, planning-and-task-breakdown, incremental-implementation, code-review-and-quality, doubt-driven-development | Paket engineering bawaan Hermes (`~/.hermes/skills/engineering`), salinan 2026-12-04 | Nama diberi awalan `nakama-` |
| test-driven-development | Paket engineering Hermes | Ditambah bagian "The Iron Law", "Verify RED", dan tabel red flags dari Superpowers |
| systematic-debugging, receiving-code-review, verification-before-completion | [obra/superpowers](https://github.com/obra/superpowers) commit `22f0b46` (v7.0.2), lisensi MIT, lihat `LICENSE-superpowers` | Awalan `superpowers:` diganti `nakama-`, "your human partner" diganti "Nami" |

## Sengaja tidak diambil

Dari Superpowers: `subagent-driven-development`, `executing-plans`, `dispatching-parallel-agents`, `using-git-worktrees`, `using-superpowers`, `brainstorming`, `writing-plans`, `requesting-code-review`.
Semuanya mengatur koordinasi agen atau terikat ke alur subagent Claude, dan itu sudah tugas Nami.

## Update

Sesekali bandingkan dengan sumber aslinya. Untuk Superpowers: clone `obra/superpowers`, `diff -r` dengan folder skill di sini, lalu bawa perubahan yang relevan secara manual.
