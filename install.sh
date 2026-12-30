#!/bin/sh
# AgentWiki Blood — Installer & One-Command MCP Setup Script
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/aswin402/agent_wiki_blood/main/install.sh | sh
#   curl -fsSL https://raw.githubusercontent.com/aswin402/agent_wiki_blood/main/install.sh | sh -s -- --mcp claude
#   curl -fsSL https://raw.githubusercontent.com/aswin402/agent_wiki_blood/main/install.sh | sh -s -- --mcp all --sync .
set -eu

REPO="aswin402/agent_wiki_blood"
BIN_NAME="agent_wiki_blood"
INSTALL_DIR="${AGENT_WIKI_INSTALL_DIR:-$HOME/.local/bin}"
DB_PATH="${AGENT_WIKI_DB:-$HOME/.agent_wiki/wiki.awbin}"
VERSION="latest"
MCP_TARGETS=""
SYNC_DIR=""
FROM_SOURCE=0
DRY_RUN=0
LOCAL_BIN=""

usage() {
    cat <<EOF
AgentWiki Blood Installer & MCP Setup

Usage:
  install.sh [OPTIONS]

Options:
  --dir <DIR>          Install directory for binary (default: ~/.local/bin)
  --db <PATH>          Default wiki store path (default: ~/.agent_wiki/wiki.awbin)
  --version <TAG>      Release tag to install, e.g. v0.2.0 (default: latest)
  --mcp <CLIENTS>      Configure MCP clients automatically (comma-separated):
                         claude, cursor, opencode, windsurf, vscode, claude-desktop, all, none
  --sync <DIR>         Index <DIR> into --db right after installation
  --from-source        Build natively from source using the local Blood compiler
  --local-bin <PATH>   Install from an existing local binary (offline/testing)
  --dry-run            Show actions without writing files
  -h, --help           Show this help message

Examples:
  curl -fsSL https://raw.githubusercontent.com/$REPO/main/install.sh | sh
  curl -fsSL https://raw.githubusercontent.com/$REPO/main/install.sh | sh -s -- --mcp claude
  curl -fsSL https://raw.githubusercontent.com/$REPO/main/install.sh | sh -s -- --mcp cursor,opencode --sync .
EOF
}

log() {
    printf '[agent_wiki_blood] %s\n' "$*"
}

warn() {
    printf '[agent_wiki_blood] warning: %s\n' "$*" >&2
}

die() {
    printf '[agent_wiki_blood] error: %s\n' "$*" >&2
    exit 1
}

while [ $# -gt 0 ]; do
    case "$1" in
        --dir)
            [ $# -ge 2 ] || die "--dir requires a path"
            INSTALL_DIR="$2"
            shift 2
            ;;
        --db)
            [ $# -ge 2 ] || die "--db requires a path"
            DB_PATH="$2"
            shift 2
            ;;
        --version)
            [ $# -ge 2 ] || die "--version requires a release tag (e.g. v0.2.0)"
            VERSION="$2"
            shift 2
            ;;
        --mcp)
            [ $# -ge 2 ] || die "--mcp requires a client name (claude, cursor, opencode, windsurf, vscode, claude-desktop, all, none)"
            MCP_TARGETS="$2"
            shift 2
            ;;
        --sync)
            [ $# -ge 2 ] || die "--sync requires a directory path"
            SYNC_DIR="$2"
            shift 2
            ;;
        --from-source)
            FROM_SOURCE=1
            shift
            ;;
        --local-bin)
            [ $# -ge 2 ] || die "--local-bin requires a file path"
            LOCAL_BIN="$2"
            shift 2
            ;;
        --dry-run)
            DRY_RUN=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            die "unknown option: $1 (run with --help)"
            ;;
    esac
done

download_file() {
    url="$1"
    dest="$2"
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$url" -o "$dest"
    elif command -v wget >/dev/null 2>&1; then
        wget -qO "$dest" "$url"
    else
        die "neither curl nor wget is installed"
    fi
}

verify_sha256() {
    file="$1"
    sums="$2"
    asset_name="$3"
    expected=$(grep "  ${asset_name}\$" "$sums" 2>/dev/null | awk '{print $1}' | head -n 1 || true)
    if [ -z "$expected" ]; then
        warn "no matching entry for ${asset_name} in SHA256SUMS.txt; skipping checksum verification"
        return 0
    fi
    if command -v sha256sum >/dev/null 2>&1; then
        actual=$(sha256sum "$file" | awk '{print $1}')
    elif command -v shasum >/dev/null 2>&1; then
        actual=$(shasum -a 256 "$file" | awk '{print $1}')
    else
        warn "neither sha256sum nor shasum found; skipping checksum verification"
        return 0
    fi
    if [ "$actual" != "$expected" ]; then
        die "SHA-256 mismatch for ${asset_name} (expected ${expected}, got ${actual})"
    fi
    log "Verified SHA-256 checksum (${actual})"
}

detect_asset() {
    os=$(uname -s)
    arch=$(uname -m)
    case "${os}:${arch}" in
        Linux:x86_64|Linux:amd64)
            printf '%s' "agent_wiki_blood-linux-x86_64"
            ;;
        *)
            printf '%s' ""
            ;;
    esac
}

TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/agent_wiki_install.XXXXXX")
cleanup() {
    rm -rf "$TMP_DIR"
}
trap cleanup EXIT

STAGED_BIN="$TMP_DIR/$BIN_NAME"
FINAL_BIN="$INSTALL_DIR/$BIN_NAME"

if [ -n "$LOCAL_BIN" ]; then
    [ -f "$LOCAL_BIN" ] || die "local binary not found: $LOCAL_BIN"
    log "Installing from local binary: $LOCAL_BIN"
    cp "$LOCAL_BIN" "$STAGED_BIN"
    chmod +x "$STAGED_BIN"
elif [ "$FROM_SOURCE" -eq 1 ]; then
    command -v blood >/dev/null 2>&1 || die "--from-source requires the Blood compiler (https://github.com/anomalyco/blood)"
    if [ -f "./package.blood" ] && grep -q 'name: "agent_wiki"' "./package.blood" 2>/dev/null; then
        SRC_DIR="."
    else
        command -v git >/dev/null 2>&1 || die "git is required to clone $REPO"
        SRC_DIR="$TMP_DIR/src"
        log "Cloning https://github.com/$REPO.git ..."
        git clone --depth 1 "https://github.com/$REPO.git" "$SRC_DIR"
    fi
    log "Building native binary with Blood (BLOOD_CPU=native --lto=full)..."
    if [ "$DRY_RUN" -eq 0 ]; then
        (cd "$SRC_DIR" && BLOOD_CPU=native blood build --lto=full -o "$STAGED_BIN")
        chmod +x "$STAGED_BIN"
    fi
else
    ASSET=$(detect_asset)
    if [ -z "$ASSET" ]; then
        if command -v blood >/dev/null 2>&1; then
            warn "No prebuilt binary for $(uname -s)/$(uname -m); falling back to native source build via blood."
            FROM_SOURCE=1
            command -v git >/dev/null 2>&1 || die "git is required to clone $REPO"
            SRC_DIR="$TMP_DIR/src"
            git clone --depth 1 "https://github.com/$REPO.git" "$SRC_DIR"
            if [ "$DRY_RUN" -eq 0 ]; then
                (cd "$SRC_DIR" && BLOOD_CPU=native blood build --lto=full -o "$STAGED_BIN")
                chmod +x "$STAGED_BIN"
            fi
        else
            die "No prebuilt binary for $(uname -s)/$(uname -m) and 'blood' compiler not found. Install Blood (https://github.com/anomalyco/blood) and re-run with --from-source."
        fi
    else
        if [ "$VERSION" = "latest" ]; then
            BASE_URL="https://github.com/$REPO/releases/latest/download"
        else
            BASE_URL="https://github.com/$REPO/releases/download/$VERSION"
        fi
        BIN_URL="$BASE_URL/$ASSET"
        SUMS_URL="$BASE_URL/SHA256SUMS.txt"
        log "Downloading $ASSET ($VERSION) from GitHub Releases..."
        if [ "$DRY_RUN" -eq 0 ]; then
            if ! download_file "$BIN_URL" "$STAGED_BIN"; then
                # Backward-compatible fallback to legacy asset name if an older tag is pinned
                FALLBACK_URL="$BASE_URL/$BIN_NAME"
                warn "$BIN_URL unavailable; trying $FALLBACK_URL"
                download_file "$FALLBACK_URL" "$STAGED_BIN" || die "failed to download binary from $BIN_URL"
            else
                if download_file "$SUMS_URL" "$TMP_DIR/SHA256SUMS.txt" 2>/dev/null; then
                    verify_sha256 "$STAGED_BIN" "$TMP_DIR/SHA256SUMS.txt" "$ASSET"
                fi
            fi
            chmod +x "$STAGED_BIN"
        else
            log "[dry-run] would download $BIN_URL -> $FINAL_BIN"
        fi
    fi
fi

if [ "$DRY_RUN" -eq 0 ]; then
    mkdir -p "$INSTALL_DIR"
    mv "$STAGED_BIN" "$FINAL_BIN"
    chmod 755 "$FINAL_BIN"
    mkdir -p "$(dirname "$DB_PATH")"
    log "Installed binary -> $FINAL_BIN"
    # Verify the installed binary executes cleanly
    if ! "$FINAL_BIN" mcp-config "$DB_PATH" "$FINAL_BIN" >/dev/null 2>&1; then
        die "installed binary failed self-check ($FINAL_BIN)"
    fi
    log "Binary self-check passed."
else
    log "[dry-run] would install binary -> $FINAL_BIN and create $(dirname "$DB_PATH")"
fi

if [ -n "$SYNC_DIR" ]; then
    if [ "$DRY_RUN" -eq 0 ]; then
        log "Syncing $SYNC_DIR -> $DB_PATH ..."
        "$FINAL_BIN" sync "$SYNC_DIR" "$DB_PATH"
    else
        log "[dry-run] would run: $FINAL_BIN sync $SYNC_DIR $DB_PATH"
    fi
fi

# Safely merge an MCP server entry into a JSON config file without overwriting existing servers.
merge_json_mcp() {
    cfg_file="$1"
    mode="$2" # standard | opencode | vscode
    if [ "$DRY_RUN" -eq 1 ]; then
        log "[dry-run] would register 'agent-wiki' MCP in $cfg_file ($mode)"
        return 0
    fi
    if ! command -v python3 >/dev/null 2>&1; then
        warn "python3 not found; cannot auto-edit $cfg_file. Paste the JSON snippet below manually."
        return 1
    fi
    mkdir -p "$(dirname "$cfg_file")"
    python3 - "$cfg_file" "$mode" "$FINAL_BIN" "$DB_PATH" <<'PY'
import json, os, shutil, sys, tempfile

cfg_file, mode, bin_path, db_path = sys.argv[1:5]
data = {}
if os.path.exists(cfg_file) and os.path.getsize(cfg_file) > 0:
    try:
        with open(cfg_file, "r", encoding="utf-8") as f:
            data = json.load(f)
        if not isinstance(data, dict):
            raise ValueError("top-level JSON is not an object")
    except Exception as e:
        sys.stderr.write(f"[agent_wiki_blood] warning: skipping {cfg_file} (invalid JSON: {e})\n")
        sys.exit(1)
    bak = cfg_file + ".bak"
    if not os.path.exists(bak):
        shutil.copy2(cfg_file, bak)

if mode == "opencode":
    mcp = data.setdefault("mcp", {})
    mcp["agent-wiki"] = {
        "type": "local",
        "command": [bin_path, "mcp", db_path],
        "enabled": True,
    }
elif mode == "vscode":
    servers = data.setdefault("servers", {})
    servers["agent-wiki"] = {
        "type": "stdio",
        "command": bin_path,
        "args": ["mcp", db_path],
    }
else:
    servers = data.setdefault("mcpServers", {})
    servers["agent-wiki"] = {
        "command": bin_path,
        "args": ["mcp", db_path],
    }

fd, tmp_path = tempfile.mkstemp(dir=os.path.dirname(os.path.abspath(cfg_file)), prefix=".aw_mcp_")
try:
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2)
        f.write("\n")
    os.replace(tmp_path, cfg_file)
except Exception:
    if os.path.exists(tmp_path):
        os.unlink(tmp_path)
    raise
PY
    log "Configured MCP server 'agent-wiki' -> $cfg_file"
}

configure_client() {
    client="$1"
    case "$client" in
        claude|claude-code)
            if [ "$DRY_RUN" -eq 0 ] && command -v claude >/dev/null 2>&1; then
                if claude mcp add --scope user agent-wiki -- "$FINAL_BIN" mcp "$DB_PATH" >/dev/null 2>&1; then
                    log "Registered 'agent-wiki' via 'claude mcp add --scope user'"
                    return 0
                fi
            fi
            merge_json_mcp "$HOME/.claude.json" "standard" || true
            ;;
        cursor)
            merge_json_mcp "$HOME/.cursor/mcp.json" "standard" || true
            ;;
        opencode)
            merge_json_mcp "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/opencode.json" "opencode" || true
            ;;
        windsurf)
            merge_json_mcp "$HOME/.codeium/windsurf/mcp_config.json" "standard" || true
            ;;
        vscode)
            merge_json_mcp "./.vscode/mcp.json" "vscode" || true
            ;;
        claude-desktop)
            case "$(uname -s)" in
                Darwin)
                    merge_json_mcp "$HOME/Library/Application Support/Claude/claude_desktop_config.json" "standard" || true
                    ;;
                *)
                    merge_json_mcp "${XDG_CONFIG_HOME:-$HOME/.config}/Claude/claude_desktop_config.json" "standard" || true
                    ;;
            esac
            ;;
        all)
            configured=0
            if command -v claude >/dev/null 2>&1 || [ -f "$HOME/.claude.json" ]; then
                configure_client claude
                configured=$((configured + 1))
            fi
            if [ -d "$HOME/.cursor" ]; then
                configure_client cursor
                configured=$((configured + 1))
            fi
            if command -v opencode >/dev/null 2>&1 || [ -d "${XDG_CONFIG_HOME:-$HOME/.config}/opencode" ]; then
                configure_client opencode
                configured=$((configured + 1))
            fi
            if [ -d "$HOME/.codeium/windsurf" ]; then
                configure_client windsurf
                configured=$((configured + 1))
            fi
            if [ "$configured" -eq 0 ]; then
                warn "No existing MCP client config dirs detected (~/.claude.json, ~/.cursor, ~/.config/opencode, ~/.codeium/windsurf)."
                warn "Specify an explicit client, e.g. --mcp claude, --mcp cursor, --mcp opencode, or --mcp vscode."
            fi
            ;;
        none|"")
            ;;
        *)
            die "unknown MCP client '$client' (expected: claude, cursor, opencode, windsurf, vscode, claude-desktop, all, none)"
            ;;
    esac
}

if [ -n "$MCP_TARGETS" ]; then
    OLD_IFS="$IFS"
    IFS=','
    for tgt in $MCP_TARGETS; do
        IFS="$OLD_IFS"
        configure_client "$tgt"
        IFS=','
    done
    IFS="$OLD_IFS"
fi

# Print PATH guidance if INSTALL_DIR is not currently in PATH
case ":$PATH:" in
    *":$INSTALL_DIR:"*) ;;
    *)
        printf '\n'
        warn "$INSTALL_DIR is not in your PATH. Add it to your shell profile (~/.bashrc or ~/.zshrc):"
        printf '  export PATH="%s:$PATH"\n' "$INSTALL_DIR"
        ;;
esac

cat <<EOF

================================================================================
  AgentWiki Blood is ready!
================================================================================
  Binary:  $FINAL_BIN
  Store:   $DB_PATH

Quick Start:
  1. Index your current project into your wiki store:
       $FINAL_BIN sync . "$DB_PATH"

  2. Search or pack context directly from CLI:
       $FINAL_BIN search "$DB_PATH" "architecture"
       $FINAL_BIN pack "$DB_PATH" 600 "architecture"

  3. Connect to any MCP client (Stdio JSON-RPC 2.0):
       Claude Code:  claude mcp add --scope user agent-wiki -- "$FINAL_BIN" mcp "$DB_PATH"
       JSON snippet (Cursor / Windsurf / Antigravity / Claude Desktop):
         {
           "mcpServers": {
             "agent-wiki": {
               "command": "$FINAL_BIN",
               "args": ["mcp", "$DB_PATH"]
             }
           }
         }

  4. Or run live Streamable HTTP/SSE MCP + real-time watcher:
       $FINAL_BIN http-mcp "$DB_PATH" 8787      # http://127.0.0.1:8787/mcp (health: /health)
       $FINAL_BIN watch . "$DB_PATH" 500        # Live sync + AgentShield guard
       $FINAL_BIN lsp "$DB_PATH"                # Wiki LSP 3.17 ([[Wikilink]] completion & hover)
================================================================================
EOF
