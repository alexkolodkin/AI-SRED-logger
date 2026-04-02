# AI-SRED-logger

Automatic SR&ED (Scientific Research & Experimental Development) documentation for [Claude Code](https://claude.ai/claude-code). Every technical roadblock, architecture decision, and research investigation gets logged in CRA-ready language — without you lifting a finger.

## What it does

Once installed, Claude Code will automatically:

1. **Create a `sred-log.md`** in every project you work on (using the folder name as the project title)
2. **Log entries** whenever it encounters technological uncertainty, weighs competing approaches, researches unfamiliar patterns, or works around limitations
3. **Write in CRA consultant voice** — each entry is framed around the three SR&ED pillars: technological uncertainty, systematic investigation, and technological advancement

You don't need to prompt it, run any commands, or remember to document anything. It just happens.

## Example entry

```markdown
### 2026-03-15 — WebSocket reconnection strategy under intermittent network failure
**Uncertainty:** Standard reconnection with exponential backoff failed to maintain message ordering guarantees when the connection dropped mid-stream. No documented approach existed for preserving in-flight message state across reconnections in this framework.
**Investigation:** Evaluated three approaches: client-side message queue with sequence IDs, server-side replay buffer triggered on reconnect, and a hybrid approach using localStorage as a temporary write-ahead log.
**Outcome:** Hybrid approach selected — localStorage WAL provided durability across reconnections without requiring server-side changes. This advanced understanding of reliable messaging patterns within browser-side constraints.
```

## Install

**Option 1: One-liner**

```bash
git clone git@github.com:alexkolodkin/AI-SRED-logger.git /tmp/AI-SRED-logger && bash /tmp/AI-SRED-logger/install.sh && rm -rf /tmp/AI-SRED-logger
```

**Option 2: Manual**

```bash
git clone git@github.com:alexkolodkin/AI-SRED-logger.git
cd AI-SRED-logger
bash install.sh
```

**Option 3: Copy-paste**

Copy the contents of [`CLAUDE.md`](./CLAUDE.md) and append it to your `~/.claude/CLAUDE.md` file.

## How it works

The install script appends SR&ED logging instructions to your `~/.claude/CLAUDE.md` — the user-level configuration file that Claude Code reads in every session, across all projects. That's it. No hooks, no plugins, no dependencies.

Claude Code then follows those instructions to:
- Check for `sred-log.md` at session start and create it if missing
- Monitor its own work for SR&ED-eligible activity
- Append datestamped entries in a consistent, CRA-aligned format

## Entry format

```markdown
### YYYY-MM-DD — [Brief descriptive title]
**Uncertainty:** What wasn't known, didn't work, or was unclear
**Investigation:** What approaches were evaluated or tried
**Outcome:** What was learned, resolved, or remains unresolved
```

## What gets logged

| Trigger | Example |
|---|---|
| Technical roadblock | API returns undocumented error, build fails in unexpected way |
| Architecture decision | Choosing between SSR and CSR for performance-critical page |
| Research & investigation | Exploring unfamiliar library API, reading source code to understand behavior |
| Hypothesis testing | "This might work if we..." followed by experimentation |
| Workaround | Finding an alternative path around a platform limitation |

Routine tasks (installing packages, formatting, simple CRUD) are **not** logged unless they involve genuine uncertainty.

## Uninstall

Remove the `## SR&ED Documentation (Automatic)` section from `~/.claude/CLAUDE.md`.

## Why this matters

SR&ED tax credits are one of the most valuable incentives for Canadian tech companies — but the documentation burden is real. Most teams scramble at year-end to reconstruct what happened months ago. This tool captures it in real-time, in the right language, as a natural side-effect of development work.

## Requirements

- [Claude Code](https://claude.ai/claude-code) CLI, desktop app, or IDE extension

## License

MIT
