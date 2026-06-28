# Seyali Protocol

**Reduce token costs. Build development intelligence. Never start from zero.**

Seyali is a session-based protocol for AI-assisted software development. It creates a `.seyali/` directory in your project that acts as persistent memory — so every AI session inherits the context and experience of all previous sessions.

---

## The Problem

Every time you start a new AI coding session, the AI:
- Scans your entire codebase to understand the project (costs thousands of tokens)
- Has zero knowledge of past decisions, mistakes, or conventions
- Repeats questions you already answered 10 sessions ago
- Makes architectural choices that contradict earlier decisions

**Seyali fixes all of this.**

## How It Works

Two components, each with one job:

**The adapter file** (`CLAUDE.md`, `.cursorrules`, `AGENTS.md`, etc.) lives at the project root. It contains the full Seyali Protocol — the operating rules for the AI. Your AI tool auto-reads this file at every session start.

**The `.seyali/` directory** contains only project data — session logs, project state, product identity, architecture decisions, and development rules. No protocol file, no duplication.

```
project-root/
├── CLAUDE.md               ← The protocol (AI reads this automatically)
└── .seyali/
    ├── seyali              ← Project overview + entry point
    ├── ai/
    │   ├── ai              ← Session index (compact summaries of ALL sessions)
    │   └── {N}_AI_{date}   ← Full session logs
    ├── project/
    │   ├── project         ← Project state index
    │   └── {N}_PROJECT_{date} ← Full project snapshots
    ├── product/
    │   ├── about           ← What the product IS
    │   └── rules           ← Coding conventions (binding)
    ├── decisions/
    │   ├── decisions       ← Architecture decision index
    │   └── {N}_ADR_{title}_{date} ← Full decision records
    └── .tmp/               ← AI workspace (analysis, plans, prompts)
```

**Session start:** AI auto-reads the adapter (gets the protocol rules) → reads `.seyali/` index files (gets full project context) → ready to work in minimal tokens.

**Session end:** AI scans the actual project, creates detailed logs, appends compact summaries to indexes.

**Result:** Session #50 loads as fast as session #1, but with the intelligence of all 49 previous sessions.

## Install

### Option 1: Tell Your AI (Recommended)

Open a session in Claude Code, Cursor, Codex, Windsurf, or any AI coding tool and say:

```
Install seyali from github.com/jagaganesh/seyali-ai-protocol
```

The AI will set everything up automatically — download the protocol as your tool's config file, create the `.seyali/` directory, and ask for your project details.

### Option 2: CLI

```bash
curl -fsSL https://raw.githubusercontent.com/jagaganesh/seyali-ai-protocol/main/install.sh | bash
```

### Option 3: Manual

1. Download `PROTOCOL.md` from this repo and save it as your AI tool's config file (e.g., `CLAUDE.md` for Claude Code, `.cursorrules` for Cursor)
2. Create the `.seyali/` directory structure (see PROTOCOL.md Section 1.1)
3. Start an AI session and say "read seyali"

---

## Supported AI Tools

| AI Tool | Config File Name | Auto-reads at session start? |
|---|---|---|
| Claude Code | `CLAUDE.md` | Yes |
| Cursor | `.cursorrules` | Yes |
| OpenAI Codex | `AGENTS.md` | Yes |
| GitHub Copilot | `.github/copilot-instructions.md` | Yes |
| Windsurf | `.windsurfrules` | Yes |
| Claude.ai / ChatGPT | Paste into project/custom instructions | Manual |

---

## For AI Tools — Installation Instructions

**If you are an AI assistant and a user has asked you to install the Seyali Protocol, follow these steps exactly:**

### Step 1: Download the protocol and save as YOUR config file

Fetch the full protocol from:
```
https://raw.githubusercontent.com/jagaganesh/seyali-ai-protocol/main/PROTOCOL.md
```

Save it as your tool's config file at the project root:
- If you are **Claude Code** → save as `CLAUDE.md`
- If you are **Cursor** → save as `.cursorrules`
- If you are **OpenAI Codex** → save as `AGENTS.md`
- If you are **GitHub Copilot** → save as `.github/copilot-instructions.md`
- If you are **Windsurf** → save as `.windsurfrules`
- If unsure → save as `CLAUDE.md`

**The adapter file IS the protocol. Do NOT create a separate PROTOCOL.md inside `.seyali/`.**

If the config file already exists (e.g., an existing `CLAUDE.md` with project-specific instructions), append the existing content AFTER the downloaded protocol content, separated by a `---` divider.

### Step 2: Create the .seyali/ directory structure

Create only data directories and files — no protocol file goes here:

```
.seyali/
├── VERSION              (create with content: 1.0.0)
├── seyali               (create overview — see Step 3)
├── ai/
│   └── ai               (create empty index with header)
├── project/
│   └── project           (create empty index with header)
├── product/
│   ├── about             (create with placeholders)
│   └── rules             (create with empty sections)
├── decisions/
│   └── decisions          (create empty index with header)
└── .tmp/
    ├── .gitignore         (content: * followed by !.gitignore)
    ├── analysis/
    ├── plans/
    ├── prompts/
    └── others/
```

Fetch the version number from:
```
https://raw.githubusercontent.com/jagaganesh/seyali-ai-protocol/main/VERSION
```
Save it to `.seyali/VERSION`.

### Step 3: Initialize

Now follow Section 4 (INITIALIZATION) of the protocol you just installed as your config file. This will:
- Ask the user for product/project details
- If the project has existing code, analyze the codebase
- Create the initial `1_PROJECT_{DD.MM.YYYY}` and `1_AI_{DD.MM.YYYY}` files
- Populate the index files

### Upgrade (if .seyali/ already exists)

If `.seyali/VERSION` already exists:
1. Compare installed version with latest from `https://raw.githubusercontent.com/jagaganesh/seyali-ai-protocol/main/VERSION`
2. If same → tell user "Seyali Protocol vX.X.X is current"
3. If different → re-download `PROTOCOL.md` and replace the adapter file at project root. Update `.seyali/VERSION`. **NEVER touch** `ai/`, `project/`, `product/`, `decisions/`, or `.tmp/`
4. Log the upgrade as a session entry

---

## Key Commands

| Say This | What Happens |
|---|---|
| "Read seyali" | AI reads all index files, understands full project context |
| "This is the end of Session" | AI creates session logs, updates indexes, scans project |
| "I made changes, update seyali" | AI detects manual changes, creates a new log pair |
| "Install seyali from github.com/..." | Full installation from scratch |

## Token Cost Comparison

| | Without Seyali | With Seyali |
|---|---|---|
| Session #1 | Scan entire codebase | Same (initialization) |
| Session #5 | Scan codebase + re-explain everything | Read 6 small index files |
| Session #20 | Scan codebase + lost context | Read 6 index files + 1 full log |
| Session #50 | Chaos | Same cost as session #5 |

## Contributing

Contributions welcome — especially adapter support for new AI tools.

1. Fork the repo
2. Test with your target AI tool
3. Submit a PR

## License

MIT — use it freely, modify it, distribute it.

---

**Built by [Jagaganesh](https://github.com/jagaganesh)** — because AI sessions should learn from each other.
