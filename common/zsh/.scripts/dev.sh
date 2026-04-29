#!/bin/bash

# Local binaries
export PATH="$HOME/.local/bin:$PATH"

# Linux
if [[ "$OS" == "ubuntu" || "$OS" == "arch" ]]; then
    # Neovim
    if [[ "$ARCH" == "amd64" && -d "/opt/nvim/nvim-linux-x86_64/bin" ]]; then
        export PATH="$PATH:/opt/nvim/nvim-linux-x86_64/bin"
    fi

    # Cargo
    export PATH="$HOME/.cargo/bin:$PATH"

    # Coursier
    export PATH="$PATH:$HOME/.local/share/coursier/bin"
elif [[ "$OS" == "macos" ]]; then
    # Antigravity
    export PATH="$PATH:$HOME/.antigravity/antigravity/bin"

    # Coursier
    export PATH="$PATH:$HOME/Library/Application Support/Coursier/bin"
fi

# # JVM (via Coursier)
# cs java --jvm temurin:17 --env

# Python
PYTHON_DEFAULT_VER="3.12"
function create_virtual_python_environment() {
    local use_uv="$1"

    if [[ "$use_uv" == "uv" ]]; then
        echo "Initializing project with 'uv' (Python $PYTHON_DEFAULT_VER)..."
        uv init -p "$PYTHON_DEFAULT_VER"
        uv venv -p "$PYTHON_DEFAULT_VER"
        uv sync
        uv add pip

        # Activate
        source .venv/bin/activate
        echo "uv environment created and activated."
    else 
        echo "Creating standard 'venv' (Python $PYTHON_DEFAULT_VER)..."
        "python${PYTHON_DEFAULT_VER}" -m venv .venv

        # Activate & Update
        source .venv/bin/activate
        pip install --upgrade pip
        echo "venv environment created and activated."
    fi
}
alias cpyv="create_virtual_python_environment"  # Create (usage: cpyv or cpyv uv)
alias apyv="source ./.venv/bin/activate"        # Activate
alias dpyv="deactivate"                         # Deactivate

# NodeJS, fnm
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --shell bash)"
fi

# Docker
alias dkc-stop='docker stop $(docker ps -aq)'
alias dkc-rm='docker rm $(docker ps -aq)'
alias dkv-prune='docker volume prune -f'
alias dup='docker ps -a --format "table {{.Names}}\t{{.Status}}" | sort -k3'
alias per='pnpm exec nx run'

# Kubernetes
alias k='kubectl'
alias kc='kubectl-convert'
alias kind='kind'
alias mkb='minikube'

if grep -q "YOUR_GITHUB_PAT__UNSET" ~/.cursor/mcp.json; then
    echo "WARNING: GitHub Personal Access Token (YOUR_GITHUB_PAT__UNSET) is not set in ~/.cursor/mcp.json. Cursor Github MCP may not work."
fi

# Install MCP file from Cursor to Claude Code project
install_mcp_from_cursor_to_claude() {
    local cursor_config="$HOME/.cursor/mcp.json"
    local target=".mcp.json"
    local exclude_list=()

    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --dont_include|--dont-include|--exclude)
                if [[ -z "$2" || "$2" == --* ]]; then
                    echo "[ERROR] $1 requires a value"
                    return 1
                fi
                exclude_list+=("$2")
                shift 2
                ;;
            *)
                echo "[ERROR] Unknown argument: $1"
                echo "[INFO] Usage: install_mcp_from_cursor_to_claude [--dont_include <server_name>]..."
                return 1
                ;;
        esac
    done

    # Check source exists
    if [[ ! -f "$cursor_config" ]]; then
        echo "[ERROR] Cursor MCP config not found at: $cursor_config"
        return 1
    fi

    # Check jq available
    if ! command -v jq &> /dev/null; then
        echo "[ERROR] jq is required but not installed. Install with: brew install jq"
        return 1
    fi

    # Validate cursor config is valid JSON
    if ! jq empty "$cursor_config" 2>/dev/null; then
        echo "[ERROR] Invalid JSON in: $cursor_config"
        return 1
    fi

    # Build jq exclusion array once (reused for both source and target filtering)
    local jq_exclude_array="[]"
    if [[ ${#exclude_list[@]} -gt 0 ]]; then
        echo "[INFO] Excluding servers: ${exclude_list[*]}"
        jq_exclude_array=$(printf '%s\n' "${exclude_list[@]}" | jq -R . | jq -s .)
    fi

    # Filter cursor config (respects --dont_include)
    local cursor_filtered="${target}.cursor_filtered.tmp"
    jq --argjson exclude "$jq_exclude_array" \
        '.mcpServers |= with_entries(select(.key as $k | $exclude | index($k) | not))' \
        "$cursor_config" > "$cursor_filtered"

    if [[ $? -ne 0 ]]; then
        echo "[ERROR] Failed to filter cursor config"
        rm -f "$cursor_filtered"
        return 1
    fi

    if [[ -f "$target" ]]; then
        # Target exists → merge, then strip excluded servers from final result
        echo "[INFO] Merging filtered cursor config into existing $target (cursor wins on conflict)..."

        # Validate existing target
        if ! jq empty "$target" 2>/dev/null; then
            echo "[ERROR] Invalid JSON in existing: $target"
            rm -f "$cursor_filtered"
            return 1
        fi

        # Versioned backup with timestamp
        local timestamp=$(date +%Y%m%d_%H%M%S)
        local backup="${target}.${timestamp}.bak"

        # Extra safety: if somehow backup already exists (same second), append counter
        local counter=1
        while [[ -f "$backup" ]]; do
            backup="${target}.${timestamp}_${counter}.bak"
            counter=$((counter + 1))
        done

        cp "$target" "$backup"
        echo "[INFO] Backup created: $backup"

        # Merge (cursor overrides on conflict), then strip any excluded server from final result
        # This ensures excluded servers are removed even if they exist in target
        jq -s --argjson exclude "$jq_exclude_array" \
            '(.[0] * .[1])
             | {mcpServers: (.mcpServers // {})}
             | .mcpServers |= with_entries(select(.key as $k | $exclude | index($k) | not))' \
            "$target" "$cursor_filtered" > "${target}.tmp"

        if [[ $? -ne 0 ]]; then
            echo "[ERROR] Merge failed"
            rm -f "${target}.tmp" "$cursor_filtered"
            return 1
        fi

        # Report servers that were removed from target due to exclusion
        if [[ ${#exclude_list[@]} -gt 0 ]]; then
            local removed_from_target=()
            for server in "${exclude_list[@]}"; do
                if jq -e --arg k "$server" '.mcpServers | has($k)' "$target" > /dev/null; then
                    removed_from_target+=("$server")
                fi
            done
            if [[ ${#removed_from_target[@]} -gt 0 ]]; then
                echo "[INFO] Removed excluded servers from existing target: ${removed_from_target[*]}"
            fi
        fi

        mv "${target}.tmp" "$target"

        # Show what was merged
        local added
        added=$(jq -r '.mcpServers | keys[]' "$cursor_filtered" | tr '\n' ' ')
        echo "[INFO] Merged servers from cursor: $added"
    else
        # Target doesn't exist → just copy the filtered version
        echo "[INFO] Creating $target from cursor config"
        cp "$cursor_filtered" "$target"
        echo "[INFO] Done"
    fi

    rm -f "$cursor_filtered"

    # Summary
    echo ""
    echo "[INFO] MCP servers now in $target:"
    jq -r '.mcpServers | keys[]' "$target" | sed 's/^/  - /'
}

list_mcp_backups() {
    ls -lt .mcp.json.*.bak 2>/dev/null || echo "[INFO] No backups found"
}
