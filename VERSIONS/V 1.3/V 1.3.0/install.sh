#!/usr/bin/env bash
#
# Duckminal installer
#
# Copies the `duck` file (sitting next to this script) to ~/.local/bin.
# Once installed, you can delete this script and the whole repository.
# No admin rights needed: everything goes in your home directory.
#
#   Install   : ./install.sh
#   Uninstall : ./install.sh --uninstall [--purge]
#   Help      : ./install.sh --help
#
set -euo pipefail

APP="duck"
MARKER="# added by the duckminal installer"
MARKER_END="# end of the duckminal installer block"
MODIFY_PATH=1
UNINSTALL=0
PURGE=0

info() { printf '  %s\n' "$*"; }
warn() { printf 'warning: %s\n' "$*" >&2; }
die()  { printf 'error: %s\n' "$*" >&2; exit 1; }

[ -n "${HOME:-}" ] || die "\$HOME is not set"

INSTALL_DIR="${DUCK_INSTALL_DIR:-$HOME/.local/bin}"
CONFIG_DIR="$HOME/.config/duckminal"
ENV_FILE="$CONFIG_DIR/.env"

usage() {
    cat <<EOF
Duckminal installer (no sudo, no admin password)

Usage: install.sh [options]

Options:
  --dir DIR          install in DIR instead of ~/.local/bin
                     (or set DUCK_INSTALL_DIR)
  --no-modify-path   do not touch your shell configuration file
  --uninstall        remove the duck command
  --purge            with --uninstall, also delete ~/.config/duckminal
  -h, --help         show this help

The `duck` file must sit next to this installer. If you run the installer
through `curl | bash`, it is downloaded from DUCK_URL instead.
EOF
}

while [ $# -gt 0 ]; do
    case "$1" in
        -h|--help)        usage; exit 0 ;;
        --uninstall)      UNINSTALL=1 ;;
        --purge)          PURGE=1 ;;
        --no-modify-path) MODIFY_PATH=0 ;;
        --dir)
            [ $# -ge 2 ] || die "--dir needs a path"
            INSTALL_DIR="$2"
            shift
            ;;
        *) die "unknown option: $1 (try --help)" ;;
    esac
    shift
done

# --------------------------------------------------------------------------
# Where does `duck` come from?
#   1. the file named `duck` sitting next to this installer (git clone / zip)
#   2. otherwise (curl ... | bash), it is downloaded from DUCK_URL
# --------------------------------------------------------------------------
DUCK_URL="${DUCK_URL:-https://raw.githubusercontent.com/Hachi-web/Duckminal/main/VERSIONS/V%201.3/V%201.3.0/duck}"

SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

get_duck() {
    local dest="$1"
    if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/$APP" ]; then
        cp "$SCRIPT_DIR/$APP" "$dest"
        info "using $SCRIPT_DIR/$APP"
    elif command -v curl >/dev/null 2>&1; then
        info "downloading $DUCK_URL"
        curl -fsSL "$DUCK_URL" -o "$dest" \
            || die "download failed (check DUCK_URL, or put the 'duck' file next to install.sh)"
    elif command -v wget >/dev/null 2>&1; then
        info "downloading $DUCK_URL"
        wget -qO "$dest" "$DUCK_URL" \
            || die "download failed (check DUCK_URL, or put the 'duck' file next to install.sh)"
    else
        die "no 'duck' file next to install.sh, and neither curl nor wget is available"
    fi
    head -n 1 "$dest" | grep -q '^#!.*bash' || die "the 'duck' file is not a bash script, aborting"
}

# --------------------------------------------------------------------------
# Shell configuration helpers
# --------------------------------------------------------------------------
detect_rc() {
    case "$(basename "${SHELL:-}")" in
        zsh)  echo "${ZDOTDIR:-$HOME}/.zshrc" ;;
        bash)
            if [ "$(uname -s)" = "Darwin" ]; then
                echo "$HOME/.bash_profile"
            else
                echo "$HOME/.bashrc"
            fi
            ;;
        fish) echo "$HOME/.config/fish/config.fish" ;;
        *)    echo "$HOME/.profile" ;;
    esac
}

in_path() {
    case ":$PATH:" in
        *":$INSTALL_DIR:"*) return 0 ;;
        *) return 1 ;;
    esac
}

add_to_path() {
    local rc shown tmp add_path
    rc="$(detect_rc)"

    # Keep the config portable: write $HOME instead of the absolute path.
    shown="${INSTALL_DIR/#"$HOME"/\$HOME}"
    add_path=1
    in_path && add_path=0

    mkdir -p "$(dirname "$rc")"

    if [ -f "$rc" ] && grep -qF "$MARKER" "$rc"; then
        tmp="$(mktemp)"
        if grep -qF "$MARKER_END" "$rc"; then
            awk -v m="$MARKER" -v e="$MARKER_END" '
                $0 == m { inside=1; next }
                inside && $0 == e { inside=0; next }
                !inside { print }
            ' "$rc" > "$tmp"
        else
            awk -v m="$MARKER" 'skip { skip=0; next } $0 == m { skip=1; next } { print }' "$rc" > "$tmp"
        fi
        cat "$tmp" > "$rc"
        rm -f "$tmp"
    fi

    if [ "$(basename "$rc")" = "config.fish" ]; then
        {
            printf '\n%s\n' "$MARKER"
            if [ "$add_path" -eq 1 ]; then
                printf 'fish_add_path "%s"\n' "$shown"
            fi
            printf 'set -gx DUCK_EXEC "%s/duck"\n' "$shown"
            cat <<'EOF_FISH'
function duck
    set cd_file (mktemp)
    env DUCK_CD_FILE="$cd_file" "$DUCK_EXEC" $argv
    set duck_status $status
    if test -s "$cd_file"
        set duck_dir (tail -n 1 "$cd_file")
        builtin cd "$duck_dir"; or set duck_status 1
    end
    rm -f "$cd_file"
    return $duck_status
end
EOF_FISH
            printf '%s\n' "$MARKER_END"
        } >> "$rc"
    else
        {
            printf '\n%s\n' "$MARKER"
            if [ "$add_path" -eq 1 ]; then
                printf 'export PATH="%s:$PATH"\n' "$shown"
            fi
            printf 'DUCK_EXEC="%s/duck"\n' "$shown"
            cat <<'EOF_SH'
duck() {
    local cd_file duck_status duck_dir
    cd_file="$(mktemp)" || return 1
    DUCK_CD_FILE="$cd_file" "$DUCK_EXEC" "$@"
    duck_status=$?
    duck_dir="$(tail -n 1 "$cd_file" 2>/dev/null)"
    if [ -n "$duck_dir" ]; then
        builtin cd -- "$duck_dir" || duck_status=1
    fi
    rm -f "$cd_file"
    return "$duck_status"
}
EOF_SH
            printf '%s\n' "$MARKER_END"
        } >> "$rc"
    fi
    info "added $INSTALL_DIR to your PATH in $rc"
}

remove_from_path() {
    local f tmp
    for f in "${ZDOTDIR:-$HOME}/.zshrc" "$HOME/.bashrc" "$HOME/.bash_profile" \
             "$HOME/.profile" "$HOME/.config/fish/config.fish"; do
        if [ -f "$f" ] && grep -qF "$MARKER" "$f"; then
            tmp="$(mktemp)"
            if grep -qF "$MARKER_END" "$f"; then
                awk -v m="$MARKER" -v e="$MARKER_END" '
                    $0 == m { inside=1; next }
                    inside && $0 == e { inside=0; next }
                    !inside { print }
                ' "$f" > "$tmp"
            else
                awk -v m="$MARKER" 'skip { skip=0; next } $0 == m { skip=1; next } { print }' "$f" > "$tmp"
            fi
            cat "$tmp" > "$f"
            rm -f "$tmp"
            info "cleaned PATH entry in $f"
        fi
    done
}

# --------------------------------------------------------------------------
# Uninstall
# --------------------------------------------------------------------------
do_uninstall() {
    if [ -e "$INSTALL_DIR/$APP" ]; then
        rm -f "$INSTALL_DIR/$APP"
        info "removed $INSTALL_DIR/$APP"
    else
        info "nothing to remove in $INSTALL_DIR"
    fi

    remove_from_path

    if [ "$PURGE" -eq 1 ]; then
        rm -rf "$CONFIG_DIR"
        info "removed $CONFIG_DIR"
    elif [ -d "$CONFIG_DIR" ]; then
        info "kept $CONFIG_DIR (use --purge to delete it)"
    fi

    echo
    echo "Duckminal uninstalled. The ducks will remember you."
}

# --------------------------------------------------------------------------
# Install
# --------------------------------------------------------------------------
do_install() {
    local tmp

    mkdir -p "$INSTALL_DIR" 2>/dev/null \
        || die "cannot create $INSTALL_DIR (no admin rights needed: pick a folder you own with --dir)"
    [ -w "$INSTALL_DIR" ] \
        || die "$INSTALL_DIR is not writable (pick a folder you own with --dir)"

    # Write to a temp file first so a failed install never leaves a broken command.
    tmp="$(mktemp "$INSTALL_DIR/.duck.XXXXXX")"
    trap 'rm -f "$tmp"' EXIT
    get_duck "$tmp"
    bash -n "$tmp" || die "embedded script has a syntax error, aborting"
    chmod 755 "$tmp"
    mv -f "$tmp" "$INSTALL_DIR/$APP"
    trap - EXIT
    info "installed $INSTALL_DIR/$APP"

    # Config: create it, but never reset an existing duckDuckUse counter.
    if [ ! -f "$ENV_FILE" ]; then
        mkdir -p "$CONFIG_DIR"
        echo "DUCKDUCKUSE=0" > "$ENV_FILE"
        info "created $ENV_FILE"
    else
        info "kept existing config $ENV_FILE"
    fi

    if [ "$MODIFY_PATH" -eq 1 ]; then
        add_to_path
    elif ! in_path; then
        warn "$INSTALL_DIR is not in your PATH"
    fi

    # Warn if another `duck` would shadow ours.
    local found
    found="$(command -v "$APP" 2>/dev/null || true)"
    if [ -n "$found" ] && [ "$found" != "$INSTALL_DIR/$APP" ]; then
        warn "another '$APP' is found first in your PATH: $found"
    fi

    echo
    echo "Duckminal installed. You can now delete this installer and the repository."
    if in_path; then
        echo "Try it:  duck date"
    else
        echo "Open a new terminal, then try:  duck date"
    fi
}

if [ "$UNINSTALL" -eq 1 ]; then
    do_uninstall
else
    do_install
fi
