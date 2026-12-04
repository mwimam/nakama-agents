#!/usr/bin/env bash
# Pasang Nakama Agent System ke Hermes Agent.
# - Menambahkan hermes/skills dan shared-skills repo ini ke skills.external_dirs
#   profile utama, franky, dan zoro (tanpa menghapus entri lain)
# - Memasang hermes/SOUL.md sebagai identitas Nami (symlink, SOUL.md lama dicadangkan)
# - Memasang persona Franky dan Zoro sebagai SOUL.md profile masing-masing (symlink)
# Aman dijalankan berulang kali. Pakai --dry-run untuk melihat langkahnya saja.

set -euo pipefail

DRY_RUN=0
[ "${1:-}" = "--dry-run" ] && DRY_RUN=1

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$REPO_DIR/hermes/skills"
SOUL_SRC="$REPO_DIR/hermes/SOUL.md"
HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
SOUL_DST="$HERMES_HOME/SOUL.md"

run() {
  echo "+ $*"
  [ "$DRY_RUN" -eq 1 ] || "$@"
}

command -v hermes >/dev/null || { echo "✗ Perintah 'hermes' tidak ditemukan. Install Hermes Agent dulu." >&2; exit 1; }
command -v python3 >/dev/null || { echo "✗ python3 tidak ditemukan." >&2; exit 1; }
[ -f "$SKILLS_DIR/nakama-crew/SKILL.md" ] || { echo "✗ Skill tidak ditemukan di $SKILLS_DIR" >&2; exit 1; }

echo "== 1/3 Skill: skills.external_dirs"
SHARED_DIR="$REPO_DIR/shared-skills"
add_dir() {  # add_dir <profile|""> <dir>
  local profile="$1" dir="$2" current merged
  local -a hp=(hermes)
  [ -n "$profile" ] && hp=(hermes -p "$profile")
  current="$("${hp[@]}" config get skills.external_dirs --json 2>/dev/null || echo null)"
  merged="$(CURRENT="$current" NEW_DIR="$dir" python3 -I -c '
import json, os
try:
    cur = json.loads(os.environ["CURRENT"])
except ValueError:
    cur = None
cur = cur if isinstance(cur, list) else []
new = os.environ["NEW_DIR"]
norm = lambda p: os.path.realpath(os.path.expanduser(os.path.expandvars(str(p))))
if any(norm(p) == norm(new) for p in cur):
    print("")
else:
    print(json.dumps(cur + [new]))
')"
  if [ -z "$merged" ]; then
    echo "  ${profile:-utama}: sudah terdaftar $dir"
  else
    run "${hp[@]}" config set skills.external_dirs "$merged"
  fi
}
add_dir "" "$SKILLS_DIR"
add_dir "" "$SHARED_DIR"
for p in franky zoro; do
  if [ -d "$HERMES_HOME/profiles/$p" ]; then
    add_dir "$p" "$SKILLS_DIR"
    add_dir "$p" "$SHARED_DIR"
  else
    echo "  profile $p belum ada, dilewati (lihat references/crew-profiles.md)"
  fi
done

echo "== 2/3 Identitas Nami: $SOUL_DST"
run mkdir -p "$HERMES_HOME"
if [ -L "$SOUL_DST" ] && [ "$(readlink "$SOUL_DST")" = "$SOUL_SRC" ]; then
  echo "  symlink sudah benar"
else
  if [ -e "$SOUL_DST" ] || [ -L "$SOUL_DST" ]; then
    backup="$SOUL_DST.bak.$(date +%Y%m%d%H%M%S)"
    run mv "$SOUL_DST" "$backup"
    echo "  SOUL.md lama dicadangkan ke $backup"
  fi
  run ln -s "$SOUL_SRC" "$SOUL_DST"
fi

echo "== Persona kru: profile franky dan zoro"
for p in franky zoro; do
  dst="$HERMES_HOME/profiles/$p/SOUL.md"
  src="$SKILLS_DIR/nakama-crew/references/crew/$p.md"
  if [ ! -d "$HERMES_HOME/profiles/$p" ]; then
    echo "  profile $p belum ada, dilewati"
  elif [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "  $p: symlink sudah benar"
  else
    if [ -e "$dst" ] || [ -L "$dst" ]; then
      run mv "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
    fi
    run ln -s "$src" "$dst"
  fi
done

echo "== 3/3 Cek"
if [ "$DRY_RUN" -eq 1 ]; then
  echo "  (dry-run, dilewati)"
else
  # Tangkap dulu: dengan pipefail, `cmd | grep -q` bisa gagal palsu (SIGPIPE).
  # Nama di tabel terpotong, jadi cocokkan awalannya saja.
  for p in "" franky zoro; do
    hp=(hermes); [ -n "$p" ] && hp=(hermes -p "$p")
    [ -z "$p" ] || [ -d "$HERMES_HOME/profiles/$p" ] || continue
    list="$("${hp[@]}" skills list 2>/dev/null || true)"
    n="$(printf '%s\n' "$list" | grep -c 'nakama-' || true)"
    if printf '%s\n' "$list" | grep -q 'nakama-crew' && printf '%s\n' "$list" | grep -q 'nakama-test-dri'; then
      echo "  ✓ ${p:-utama}: nakama-crew dan shared-skills terdaftar ($n skill nakama-)"
    else
      echo "  ⚠ ${p:-utama}: skill nakama- belum lengkap di 'hermes skills list' ($n ditemukan)." >&2
    fi
  done
fi

cat <<EOF

Selesai. Langkah manual yang tersisa:
  - Atur model kru di ~/.hermes/config.yaml bagian 'delegation' (lihat README bagian 9).
  - Restart gateway/sesi Hermes supaya SOUL.md dan skill baru terbaca.
EOF
