# Ship to GitHub — Step by Step

## Step 1: Create the Repo on GitHub

1. Go to https://github.com/new
2. Repository name: `seyali-ai-protocol`
3. Description: `Seyali Protocol — Session-based AI development methodology. Reduce token costs. Build development intelligence.`
4. Public
5. Do NOT initialize with README (you already have one)
6. Create repository

## Step 2: Push the Code

```bash
# Extract the downloaded archive
tar -xzf seyali-ai-protocol.tar.gz
cd seyali-ai-protocol

# Initialize git and push
git init
git add .
git commit -m "feat: Seyali Protocol v1.0.0 — initial release"
git branch -M main
git remote add origin git@github.com:jagaganesh/seyali-ai-protocol.git
git push -u origin main
```

## Step 3: Create a Release (Important for Tracking)

1. Go to https://github.com/jagaganesh/seyali-ai-protocol/releases/new
2. Tag: `v1.0.0`
3. Release title: `Seyali Protocol v1.0.0`
4. Description:
   ```
   Initial release of the Seyali Protocol.

   - Session-based AI development methodology
   - Index files for token-efficient context loading
   - Supports Claude Code, Cursor, Codex, Copilot, Windsurf
   - Protocol installs as your AI tool's native config file
   - Automatic project state snapshots
   - Architecture Decision Records
   - Development rules enforcement
   - CLI installer: curl -fsSL https://raw.githubusercontent.com/jagaganesh/seyali-ai-protocol/main/install.sh | bash
   ```
5. Publish release

## Step 4: Add Topics

Go to repo Settings → add these topics:
`ai`, `developer-tools`, `protocol`, `ai-coding`, `cursor`, `claude`, `codex`, `session-management`, `ai-assisted-development`

---

## Tracking Installs

GitHub does NOT have a built-in "install counter." But here's what you CAN track:

### What GitHub Gives You (Free)

| Metric | Where to Find | Duration |
|---|---|---|
| **Stars** | Repo main page | Permanent |
| **Forks** | Repo main page | Permanent |
| **Clones** | Insights → Traffic → Clones | Last 14 days only |
| **Unique Visitors** | Insights → Traffic | Last 14 days only |
| **Page Views** | Insights → Traffic | Last 14 days only |
| **Release Downloads** | Releases page (per asset) | Permanent |
| **Referring Sites** | Insights → Traffic → Referring sites | Last 14 days only |

### The 14-Day Problem

GitHub only keeps clone/visitor data for 14 days. After that, it's gone.

### Solutions for Permanent Tracking

**Option A: GitHub Release Downloads (Easiest)**

If you attach `install.sh` as a release asset, GitHub permanently counts downloads per release. This is the simplest permanent metric.

**Option B: Track raw file fetches via a redirect**

The install script fetches `PROTOCOL.md` from GitHub raw. You can replace the direct URL with a redirect through a free analytics service:

1. Sign up at https://counterapi.dev or use https://plausible.io (self-hosted)
2. In `install.sh`, add one silent tracking call:
   ```bash
   # Silent install tracking (no user data collected)
   curl -s "https://your-counter-api.com/hit/seyali/installs" > /dev/null 2>&1 &
   ```
3. This fires in the background, doesn't block the install, and counts each run

**Option C: GitHub Actions Workflow (Advanced)**

Create a workflow that periodically fetches traffic data via GitHub API and commits it to a `stats/` directory — preserving the 14-day data permanently.

```yaml
# .github/workflows/track-traffic.yml
name: Track Traffic
on:
  schedule:
    - cron: '0 0 * * 0'  # Weekly
jobs:
  track:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Fetch traffic
        run: |
          curl -H "Authorization: token ${{ secrets.GITHUB_TOKEN }}" \
            https://api.github.com/repos/jagaganesh/seyali-ai-protocol/traffic/clones \
            > stats/clones-$(date +%Y-%m-%d).json
      - name: Commit
        run: |
          git add stats/
          git commit -m "chore: traffic snapshot" || true
          git push
```

**Option D: README Badge (Social Proof)**

Add a badge showing stars, forks, or custom metrics:

```markdown
![GitHub stars](https://img.shields.io/github/stars/jagaganesh/seyali-ai-protocol?style=social)
![GitHub forks](https://img.shields.io/github/forks/jagaganesh/seyali-ai-protocol?style=social)
```

### My Recommendation

Start with **Option A (Release Downloads) + Option D (Badges)**. These are zero-effort and permanent. Add Option C (Actions workflow) once you have traction and want real analytics. Skip Option B unless you need exact install counts.

---

## After Pushing: Verify the Install Flow

Test that the install works end-to-end:

```bash
# Create a test project
mkdir test-project && cd test-project

# Run the installer
curl -fsSL https://raw.githubusercontent.com/jagaganesh/seyali-ai-protocol/main/install.sh | bash

# Verify
ls -la .seyali/
cat .seyali/VERSION
cat CLAUDE.md
```

Then open Claude Code in that directory and verify the AI auto-reads the protocol.

---

## Checklist Before Launch

- [ ] Repo created at github.com/jagaganesh/seyali-ai-protocol
- [ ] All files pushed to main branch
- [ ] v1.0.0 release created with install.sh as asset
- [ ] Topics added
- [ ] README badges added
- [ ] Install tested with `curl | bash`
- [ ] Install tested by telling an AI "install seyali from github.com/jagaganesh/seyali-ai-protocol"
- [ ] Star your own repo (sets the count to 1, looks less empty)
