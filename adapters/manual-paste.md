# Seyali Protocol — Manual Paste Adapter (v1.0.0)

## For Claude.ai Projects / ChatGPT Custom Instructions

Copy the full content of `PROTOCOL.md` from the repo and paste it into your project instructions or custom instructions. That gives your AI the complete protocol rules.

Then paste the instructions below AFTER the protocol content:

---

This project uses the Seyali Protocol for AI-assisted development.

At the start of every conversation:
1. Follow the "Read Seyali" flow (Section 2.1 of the protocol above)
2. Read `.seyali/seyali` → then index files → then latest full logs
3. Summarize your understanding before doing any work

When the user says "This is the end of Session":
1. Follow the session-end flow (Section 2.3 of the protocol above)
2. Scan the actual project to create an accurate project state file
3. Append summaries to all index files

Key files to read at session start:
- `.seyali/seyali` → project overview
- `.seyali/ai/ai` → session history index
- `.seyali/project/project` → project state index
- `.seyali/product/about` → product identity
- `.seyali/product/rules` → development conventions (binding)
- `.seyali/decisions/decisions` → architecture decisions index

NEVER scan the codebase to understand the project — `.seyali/` already contains that understanding.
Only scan the filesystem at session end to create an accurate project state snapshot.

Protocol source: https://github.com/jagaganesh/seyali-ai-protocol
