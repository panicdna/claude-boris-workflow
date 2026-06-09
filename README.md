<h1 align="center">Claude Boris Workflow — Marketplace</h1>

<p align="center">
  <strong>The Ultimate Claude Code Workflow, packaged as an installable Claude Code marketplace.</strong><br>
  Memory Bank · 15 Agents · 19 Commands · boris-workflow methodology skill
</p>

---

## What is this?

This repository is a **Claude Code marketplace** that distributes the **`boris-workflow`** plugin.
Instead of copying a `.claude/` directory into each project, you add this marketplace once and
`/plugin install boris-workflow` into any project.

The plugin mirrors [Boris Cherny's workflow](https://x.com/bcherny/status/2007179832300581177)
(the creator of Claude Code): plan first, verify everything, document learnings, delegate to
specialists, and automate the inner loop.

```
> /boris Add user authentication with OAuth

Boris: I'll handle this end-to-end. Here's my plan:
  1. 📋 Planning — code-architect
  2. 🏗️ Implementation
  3. 🔒 Security scan — security-auditor
  4. ✅ Verification — tests, types, lint, build (verify-app)
  5. 📝 Documentation — doc-generator
  6. 🚀 Ship — commit, push, PR (git-guardian)

Memory Bank will preserve context for the next session. Shall I proceed?
```

## Install

Inside Claude Code:

```text
/plugin marketplace add panicdna/claude-boris-workflow
/plugin install boris-workflow@claude-boris-workflow
```

Then initialize the Memory Bank in your project and start working:

```text
/memory-init        # seed .claude/memory/ in your project
/boris <your task>  # let Boris orchestrate end-to-end
```

See [INSTALL.md](INSTALL.md) for local-path installation, validation, and troubleshooting.

## What's included

### Skill
- `boris-workflow` — the complete Boris Cherny workflow methodology (planning, verification
  loops, delegation, continuous learning). Reference it when orchestrating complex tasks.

### Agents (15)
| Agent | Purpose |
|-------|---------|
| `boris` | Master orchestrator |
| `memory-bank` | Session persistence |
| `security-auditor` | Security scanning (SAST/OWASP) |
| `git-guardian` | Safe git operations |
| `ci-integrator` | CI feedback loops |
| `issue-tracker` | GitHub/Linear integration |
| `mode-controller` | Behavioral modes |
| `audit-logger` | Compliance logging |
| `code-architect` | Design decisions |
| `code-simplifier` | Simplify code |
| `test-writer` | Generate tests |
| `verify-app` | End-to-end verification |
| `pr-reviewer` | Code review |
| `doc-generator` | Documentation |
| `oncall-guide` | Incident response |

### Commands (19)
| Command | Description |
|---------|-------------|
| `/boris <task>` | Full orchestrated workflow |
| `/session-start` | Load Memory Bank context |
| `/session-end` | Save context for next session |
| `/memory-init` | Initialize Memory Bank |
| `/verify-all` | Run tests, types, lint, build |
| `/test-and-fix` | Fix tests iteratively |
| `/security-scan` | Vulnerability scanning |
| `/review-changes` | Review the current diff |
| `/commit-push-pr` | Full git workflow with PR |
| `/quick-commit` | Fast local commit |
| `/undo` | Revert last Claude change |
| `/checkpoint [name]` | Create save point |
| `/rollback [target]` | Restore checkpoint |
| `/mode [mode]` | Switch operational modes |
| `/fix-issue <num>` | End-to-end issue resolution |
| `/ci-loop` | Push, wait for CI, fix |
| `/context` | Show context usage |
| `/first-principles` | Break down problems |
| `/update-claude-md` | Learn from mistakes |

### Memory Bank templates
`plugins/boris-workflow/memory/` holds the seed templates (`projectContext`, `activeContext`,
`progress`, `decisionLog`, `conventions`, `sessionHistory`) that `/memory-init` writes into your
project's `.claude/memory/`.

### Hook
After file edits, a `PostToolUse` hook reminds Claude to run the verification loop and to record
durable conventions via `/update-claude-md`.

## How it works

```
/boris "Add OAuth"
      │
      ▼
BORIS ORCHESTRATOR  ── memory-bank · security-auditor · git-guardian · ci-integrator
      │
      ├─ code-architect ─ test-writer ─ verify-app
      ▼
VERIFICATION LOOP   ── tests ✅ types ✅ lint ✅ build ✅
      │
      ▼
/commit-push-pr  + Memory Bank saves context
```

More detail in [docs/PHILOSOPHY.md](docs/PHILOSOPHY.md), [docs/AGENTS.md](docs/AGENTS.md), and
[docs/COMMANDS.md](docs/COMMANDS.md).

## Requirements

- Claude Code CLI
- Git, and GitHub CLI `gh` (for issue/PR/CI commands)
- Node.js (for the npm-based verification commands), as applicable to your project

## Credits

This marketplace repackages **[llcoolblaze/claude-boris](https://github.com/llcoolblaze/claude-boris)**
(“Claude Boris v2.0 — The Ultimate Claude Code Workflow”) into Claude Code marketplace form.

- **[@llcoolblaze](https://x.com/llcoolblaze)** — creator of Claude Boris
- **Boris Cherny** — creator of Claude Code, whose workflow inspired the project
- **Anthropic** — for Claude Code

## License

MIT — see [LICENSE](LICENSE).
