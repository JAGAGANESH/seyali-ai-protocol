# Adapters

## How the Protocol Reaches Your AI Tool

Each AI coding tool auto-reads a specific config file at session start. The Seyali Protocol is installed **as that config file** — the protocol IS the adapter.

```
PROTOCOL.md (in this repo)
    ↓
Install copies it as the tool's config file
    ↓
Claude Code → saved as CLAUDE.md
Cursor      → saved as .cursorrules
Codex       → saved as AGENTS.md
Copilot     → saved as .github/copilot-instructions.md
Windsurf    → saved as .windsurfrules
```

There are no separate "adapter files" — `PROTOCOL.md` is the single source of truth. The install process simply saves it with the filename your tool expects.

## Manual Paste

For AI tools that don't auto-read config files (Claude.ai web, ChatGPT), see `manual-paste.md` — a compact version you can paste into project instructions or custom instructions.

## Adding Support for a New Tool

If your AI tool reads a config file not listed above:
1. Identify the filename your tool expects
2. Copy `PROTOCOL.md` and save it with that filename
3. Submit a PR updating the README with the new tool mapping
