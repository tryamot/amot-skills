#!/bin/sh
# Installs the Amot skills for Claude Code, Codex and OpenCode.
#   sh install.sh [--agent claude|codex|opencode|all]
set -eu

agent=all
while [ $# -gt 0 ]; do
    case "$1" in
        --agent) agent="$2"; shift 2 ;;
        --agent=*) agent="${1#--agent=}"; shift ;;
        *) echo "usage: sh install.sh [--agent claude|codex|opencode|all]" >&2; exit 2 ;;
    esac
done
case "$agent" in
    claude|codex|opencode|all) ;;
    *) echo "unknown agent: $agent" >&2; exit 2 ;;
esac

source_dir="$(cd "$(dirname "$0")" && pwd)/skills"
legacy="amot-terminal amot-portal amot-tasks"

# True when <folder>/SKILL.md names <name> in its frontmatter.
is_amot_skill() {
    file="$1/SKILL.md"
    [ -f "$file" ] || return 1
    awk -v name="$2" '
        NR == 1 { if ($0 !~ /^---[ \t\r]*$/) exit 1; next }
        /^---[ \t\r]*$/ { exit 1 }
        /^name:/ {
            value = $0; sub(/^name:[ \t]*/, "", value); gsub(/["\047\r]/, "", value); sub(/[ \t]+$/, "", value)
            if (value == name) { found = 1; exit 0 }
        }
        END { exit found ? 0 : 1 }
    ' "$file"
}

install_into() {
    key="$1"; dir="$2"
    if [ "$agent" != all ] && [ "$agent" != "$key" ]; then return; fi
    mkdir -p "$dir"
    for old in $legacy; do
        if is_amot_skill "$dir/$old" "$old"; then rm -rf "$dir/$old"; fi
    done
    for skill in "$source_dir"/*/; do
        name="$(basename "$skill")"
        if [ -e "$dir/$name" ]; then
            if ! is_amot_skill "$dir/$name" "$name"; then
                echo "warning: $dir/$name is not an Amot skill: left as it is" >&2
                continue
            fi
            rm -rf "$dir/$name"
        fi
        cp -R "$skill" "$dir/$name"
    done
    echo "$key -> $dir"
}

install_into claude "$HOME/.claude/skills"
install_into codex "$HOME/.agents/skills"
install_into opencode "$HOME/.config/opencode/skills"
