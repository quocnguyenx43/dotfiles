{
    "mcpServers": {
        "filesystem": {
            "command": "npx",
            "args": [
                "-y",
                "@modelcontextprotocol/server-filesystem",
                "/Users/quocnguyen/Desktop",
                "/Users/quocnguyen/Downloads",
                "/Users/quocnguyen/qn"
            ],
            "autoStart": true,
            "enabled": true
        },
        "context7": {
            "command": "npx",
            "args": ["-y", "@upstash/context7-mcp"],
            "autoStart": true,
            "enabled": true
        },
        "mcp-search": {
            "command": "node",
            "args": [
                "/Users/quocnguyen/.claude/plugins/marketplaces/thedotmack/plugin/scripts/mcp-server.cjs"
            ]
        },
        "brave-search": {
            "command": "npx",
            "args": [
                "-y",
                "@brave/brave-search-mcp-server",
                "--transport",
                "stdio"
            ],
            "env": {
                "BRAVE_API_KEY": "${BRAVE_API_KEY}"
            }
        }
    },
    "isUsingBuiltInNodeForMcp": true,
    "preferences": {
        "menuBarEnabled": false,
        "quickEntryShortcut": "double-tap-option",
        "launchPreviewPersistSession": true,
        "coworkScheduledTasksEnabled": true,
        "ccdScheduledTasksEnabled": true,
        "sidebarMode": "chat",
        "dockBounceEnabled": true,
        "coworkWebSearchEnabled": true,
        "keepAwakeEnabled": true
    }
}
