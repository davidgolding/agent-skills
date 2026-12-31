#!/bin/sh
# Storage probe fallback for references/learnings.md (Storage section).
# Finds a read-write folder for one skill's memory bank outside the skill and the project,
# writes capability-map.md and persistence-marker.md there, and prints key=value lines:
#   status=reused|probed|none   folder=<path>   ephemeral=yes|no
# Usage: locate-learnings.sh <skill-name> [user-path]
# Exit codes: 0 folder found, 1 no writable candidate, 2 bad arguments.

set -u

skill="${1:-}"
user_path="${2:-}"

if [ -z "$skill" ]; then
  echo "status=error"; echo "message=skill name required"; exit 2
fi
case "$skill" in
  (*[!a-z0-9-]*) echo "status=error"; echo "message=skill name must be kebab-case"; exit 2 ;;
esac

today=$(date -u +%Y-%m-%d)
nl='
'
tmp_root="${TMPDIR:-/tmp}"
tmp_root="${tmp_root%/}"

# Candidates are "kind|root|folder" lines in priority order; kind is explicit
# (user path, AGENT_STORAGE_DIR, hint) or conventional.
candidates=""
add() { candidates="$candidates$1|$2|$3$nl"; }

# 1. Explicit overrides name the storage root directly.
[ -n "$user_path" ] && add explicit "$user_path" "${user_path%/}/$skill"
[ -n "${AGENT_STORAGE_DIR:-}" ] && add explicit "$AGENT_STORAGE_DIR" "${AGENT_STORAGE_DIR%/}/$skill"

# 2. Declared hints: a line naming AGENT_STORAGE_DIR followed by = or : and a path,
#    in AGENTS.md or CLAUDE.md in the cwd, its parents, and the home folder.
hint_files() {
  d=$(pwd)
  while :; do
    for f in "$d/AGENTS.md" "$d/CLAUDE.md"; do [ -f "$f" ] && printf '%s\n' "$f"; done
    [ "$d" = "/" ] && break
    d=$(dirname "$d")
  done
  if [ -n "${HOME:-}" ]; then
    for f in "$HOME/AGENTS.md" "$HOME/CLAUDE.md" "$HOME/.claude/CLAUDE.md"; do
      [ -f "$f" ] && printf '%s\n' "$f"
    done
  fi
}
hints=$(hint_files | while IFS= read -r f; do
  sed -n 's/.*AGENT_STORAGE_DIR[^=:]*[=:][[:space:]]*//p' "$f" 2>/dev/null \
    | tr -d '`"'"'" | awk 'NF { print $1; exit }'
done)
if [ -n "$hints" ]; then
  hint_lines=$(printf '%s\n' "$hints" | while IFS= read -r h; do
    case "$h" in ("~"*) h="${HOME:-}${h#\~}" ;; esac
    printf 'explicit|%s|%s\n' "$h" "${h%/}/$skill"
  done)
  candidates="$candidates$hint_lines$nl"
fi

# 3. Conventional locations, then the temp folder as a last resort.
# The platform's user-data folder: XDG when set, else the macOS, Windows, or XDG default.
data_root=""
if [ -n "${XDG_DATA_HOME:-}" ]; then
  data_root="${XDG_DATA_HOME%/}"
elif [ "$(uname -s 2>/dev/null)" = "Darwin" ] && [ -n "${HOME:-}" ]; then
  data_root="${HOME%/}/Library/Application Support"
elif [ -n "${LOCALAPPDATA:-}" ]; then
  data_root="${LOCALAPPDATA%/}"
elif [ -n "${HOME:-}" ]; then
  data_root="${HOME%/}/.local/share"
fi
[ -n "$data_root" ] && add platform "$data_root" "$data_root/agent-skills/$skill"
for m in /mnt/*; do [ -d "$m" ] && add conventional "$m" "$m/agent-skills/$skill"; done
[ -d /workspace ] && add conventional /workspace /workspace/agent-skills/"$skill"
[ -d /data ] && add conventional /data /data/agent-skills/"$skill"
add conventional "$tmp_root" "$tmp_root/agent-skills/$skill"

# Prints read-write or read-only for one folder, creating it when its root allows.
probe() {
  mkdir -p "$1" 2>/dev/null || { echo read-only; return; }
  t="$1/.probe-$$"
  if printf 'probe\n' > "$t" 2>/dev/null \
     && [ "$(cat "$t" 2>/dev/null)" = "probe" ] \
     && rm -f "$t" 2>/dev/null && [ ! -e "$t" ]; then
    echo read-write
  else
    rm -f "$t" 2>/dev/null
    echo read-only
  fi
}

is_tmp() { case "$1" in ("$tmp_root"/*|/tmp/*) echo yes ;; (*) echo no ;; esac; }

# Reuse pass: an explicit root that passes the write test is taken at once, map or not.
# Otherwise the first folder holding a capability map is reused while its marker survives
# and its write test passes; a map without its marker marks that root ephemeral.
ephemeral_roots=""
reuse=$(printf '%s' "$candidates" | while IFS='|' read -r kind root folder; do
  [ -n "$folder" ] || continue
  if [ "$kind" = "explicit" ]; then
    [ -d "$root" ] && [ "$(probe "$folder")" = "read-write" ] || continue
    if [ -f "$folder/capability-map.md" ] && [ -f "$folder/persistence-marker.md" ]; then
      echo "reuse|$folder"
    fi
    break
  fi
  if [ -f "$folder/capability-map.md" ]; then
    if [ -f "$folder/persistence-marker.md" ] && [ "$(probe "$folder")" = "read-write" ]; then
      echo "reuse|$folder"; break
    fi
    echo "ephemeral|$root"
  fi
done)

chosen=$(printf '%s\n' "$reuse" | sed -n 's/^reuse|//p')
ephemeral_roots=$(printf '%s\n' "$reuse" | sed -n 's/^ephemeral|//p')

if [ -n "$chosen" ]; then
  echo "status=reused"; echo "folder=$chosen"; echo "ephemeral=$(is_tmp "$chosen")"
  exit 0
fi

# Probe pass: take the first read-write candidate whose root is not recorded ephemeral.
results=""
chosen=""
while IFS='|' read -r kind root folder; do
  [ -n "$folder" ] || continue
  if printf '%s\n' "$ephemeral_roots" | grep -qxF "$root"; then
    results="$results- \`$folder\` - skipped (ephemeral)$nl"; continue
  fi
  if [ -z "$chosen" ]; then
    if [ "$kind" != "platform" ] && [ ! -d "$root" ]; then
      results="$results- \`$folder\` - missing$nl"; continue
    fi
    r=$(probe "$folder")
    results="$results- \`$folder\` - $r$nl"
    [ "$r" = "read-write" ] && chosen="$folder"
  else
    results="$results- \`$folder\` - not probed$nl"
  fi
done <<EOF
$candidates
EOF

if [ -z "$chosen" ]; then
  echo "status=none"; echo "folder="; echo "ephemeral=no"
  exit 1
fi

eph=$(is_tmp "$chosen")
{
  printf '# Capability Map\n\n'
  printf -- '- **Skill**: %s\n' "$skill"
  printf -- '- **Folder**: `%s`\n' "$chosen"
  printf -- '- **Possibly Ephemeral**: %s\n' "$eph"
  printf -- '- **Probed**: %s\n' "$today"
  printf -- '- **Probed By**: script\n'
  if [ -n "$ephemeral_roots" ]; then
    printf -- '- **Ephemeral Roots**:\n'
    printf '%s\n' "$ephemeral_roots" | while IFS= read -r e; do printf -- '    - `%s`\n' "$e"; done
  fi
  printf '\n## Candidates\n\n%s' "$results"
} > "$chosen/capability-map.md"

if [ ! -f "$chosen/persistence-marker.md" ]; then
  printf '# Persistence Marker\n\nCreated %s. Left unchanged so an age-based cleanup removes it first; a capability map without this file means the folder is ephemeral.\n' "$today" > "$chosen/persistence-marker.md"
fi

echo "status=probed"; echo "folder=$chosen"; echo "ephemeral=$eph"
exit 0
