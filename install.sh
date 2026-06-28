#!/bin/bash
set -e

# Seyali Protocol Installer
# https://github.com/jagaganesh/seyali-ai-protocol

REPO="jagaganesh/seyali-ai-protocol"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/$REPO/$BRANCH"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo ""
echo "  ╔═══════════════════════════════════════╗"
echo "  ║       Seyali Protocol Installer       ║"
echo "  ╚═══════════════════════════════════════╝"
echo ""

# Fetch latest version
LATEST=$(curl -fsSL "$BASE_URL/VERSION" 2>/dev/null | tr -d '[:space:]')

if [ -z "$LATEST" ]; then
    echo "Error: Could not fetch version from GitHub. Check your connection."
    exit 1
fi

# Check if already installed
if [ -f ".seyali/VERSION" ]; then
    INSTALLED=$(cat .seyali/VERSION | tr -d '[:space:]')
    if [ "$INSTALLED" = "$LATEST" ]; then
        echo -e "${GREEN}✓ Seyali Protocol v$INSTALLED is already installed and current.${NC}"
        exit 0
    fi
    echo -e "${YELLOW}Upgrading Seyali Protocol v$INSTALLED → v$LATEST...${NC}"
    echo ""

    # Upgrade: replace adapter file(s) + version only
    PROTOCOL_CONTENT=$(curl -fsSL "$BASE_URL/PROTOCOL.md")
    [ -f "CLAUDE.md" ] && echo "$PROTOCOL_CONTENT" > CLAUDE.md
    [ -f ".cursorrules" ] && echo "$PROTOCOL_CONTENT" > .cursorrules
    [ -f "AGENTS.md" ] && echo "$PROTOCOL_CONTENT" > AGENTS.md
    [ -f ".windsurfrules" ] && echo "$PROTOCOL_CONTENT" > .windsurfrules
    [ -f ".github/copilot-instructions.md" ] && echo "$PROTOCOL_CONTENT" > .github/copilot-instructions.md
    echo "$LATEST" > .seyali/VERSION

    echo -e "${GREEN}✓ Upgraded to v$LATEST. Your session data is untouched.${NC}"
    exit 0
fi

# Fresh install
echo "Installing Seyali Protocol v$LATEST..."
echo ""

# Create .seyali/ directory structure (data only — no protocol file here)
echo "  Creating .seyali/ directory structure..."
mkdir -p .seyali/{ai,project,product,decisions,.tmp/{analysis,plans,prompts,others}}

# Download protocol content
echo "  Downloading protocol..."
PROTOCOL_CONTENT=$(curl -fsSL "$BASE_URL/PROTOCOL.md")

# Save version
echo "$LATEST" > .seyali/VERSION

# Create .tmp gitignore
printf '*\n!.gitignore\n' > .seyali/.tmp/.gitignore

# Create empty index files
cat > .seyali/ai/ai << 'AIEOF'
=============================================
 AI SESSION INDEX
 Last Updated: —
=============================================

(No sessions yet)
AIEOF

cat > .seyali/project/project << 'PROJEOF'
=============================================
 PROJECT STATE INDEX
 Last Updated: —
=============================================

LATEST: (No snapshots yet)

HISTORY
-------
(No sessions yet)
PROJEOF

cat > .seyali/decisions/decisions << 'DECEOF'
=============================================
 ARCHITECTURE DECISIONS INDEX
 Last Updated: —
=============================================

(No decisions yet)
DECEOF

# Create product placeholders
cat > .seyali/product/about << 'ABOUTEOF'
=============================================
 PRODUCT IDENTITY
 Last Updated: —
=============================================

PRODUCT NAME
------------
[Not yet provided]

PURPOSE & VISION
-----------------
[Not yet provided]

TARGET USERS
------------
[Not yet provided]

USE CASES
---------
[Not yet provided]

ADDITIONAL NOTES
-----------------
[Not yet provided]
ABOUTEOF

cat > .seyali/product/rules << 'RULESEOF'
=============================================
 DEVELOPMENT RULES & CONVENTIONS
 Last Updated: —
=============================================

These rules are binding for ALL development sessions.

CODE STYLE & NAMING
--------------------
(No rules yet)

API DESIGN
----------
(No rules yet)

ARCHITECTURE RULES
------------------
(No rules yet)

DATABASE CONVENTIONS
--------------------
(No rules yet)

ERROR HANDLING
--------------
(No rules yet)

TOOLING & ENVIRONMENT
---------------------
(No rules yet)

DISCOVERED PATTERNS
--------------------
(No patterns discovered yet)
RULESEOF

# Create seyali overview
TODAY=$(date +%d.%m.%Y)
cat > .seyali/seyali << SEYALIEOF
===================================================
 SEYALI — Development Intelligence Directory
===================================================

Project Name    : [Not yet set]
Created On      : $TODAY
Last Updated    : $TODAY
Total Sessions  : 0

PURPOSE
-------
This directory is the single source of truth for all
AI-assisted and manual development on this project.

The protocol rules are in the adapter file at the
project root (e.g., CLAUDE.md, .cursorrules).
This directory contains only project data.

STRUCTURE
---------
.seyali/seyali           — This file. Overview and entry point.
.seyali/ai/ai            — AI session index. Read this for
                           complete development history.
.seyali/project/project  — Project state index. Points to
                           the latest full state snapshot.
.seyali/decisions/decisions — ADR index. Architecture decisions.
.seyali/product/about    — Product/project identity.
.seyali/product/rules    — Development conventions (binding).
.seyali/.tmp/            — AI workspace. NOT read at session start.

HOW TO USE
----------
1. At session start, follow the Read Seyali flow from
   the protocol (in your AI tool's config file).
2. At session end, create log files AND append
   summaries to the index files.

SESSION HISTORY → .seyali/ai/ai
---------------------------------
All session summaries are in .seyali/ai/ai.
SEYALIEOF

echo ""

# Install the protocol AS the adapter file
ADAPTERS_INSTALLED=""

if [ -f "CLAUDE.md" ]; then
    echo "  Detected existing CLAUDE.md — prepending protocol..."
    EXISTING=$(cat CLAUDE.md)
    echo "$PROTOCOL_CONTENT" > CLAUDE.md
    echo "" >> CLAUDE.md
    echo "---" >> CLAUDE.md
    echo "" >> CLAUDE.md
    echo "# Existing Project Instructions" >> CLAUDE.md
    echo "" >> CLAUDE.md
    echo "$EXISTING" >> CLAUDE.md
    ADAPTERS_INSTALLED="$ADAPTERS_INSTALLED CLAUDE.md"
else
    echo "$PROTOCOL_CONTENT" > CLAUDE.md
    ADAPTERS_INSTALLED="$ADAPTERS_INSTALLED CLAUDE.md"
fi

# Cursor
if [ -d ".cursor" ] || [ -f ".cursorrules" ]; then
    echo "$PROTOCOL_CONTENT" > .cursorrules
    ADAPTERS_INSTALLED="$ADAPTERS_INSTALLED .cursorrules"
fi

# Codex
if [ -f "AGENTS.md" ]; then
    echo "$PROTOCOL_CONTENT" > AGENTS.md
    ADAPTERS_INSTALLED="$ADAPTERS_INSTALLED AGENTS.md"
fi

# Windsurf
if [ -f ".windsurfrules" ]; then
    echo "$PROTOCOL_CONTENT" > .windsurfrules
    ADAPTERS_INSTALLED="$ADAPTERS_INSTALLED .windsurfrules"
fi

# Copilot
if [ -d ".github" ]; then
    echo "$PROTOCOL_CONTENT" > .github/copilot-instructions.md
    ADAPTERS_INSTALLED="$ADAPTERS_INSTALLED .github/copilot-instructions.md"
fi

echo ""
echo -e "${GREEN}╔═══════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✓ Seyali Protocol v$LATEST installed!            ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════╝${NC}"
echo ""
echo "  Protocol installed as:$ADAPTERS_INSTALLED"
echo "  Data directory: .seyali/"
echo ""
echo "  Next steps:"
echo "    1. Open an AI session (Claude Code, Cursor, etc.)"
echo "    2. The AI will automatically read the protocol"
echo "    3. Start developing — your AI now has persistent memory"
echo ""
echo "  Repo: https://github.com/$REPO"
echo "  Star ⭐ if you find it useful!"
echo ""
