# Claude Boris Workflow — Install

## Option A: Install from GitHub (recommended)

Inside Claude Code:

```text
/plugin marketplace add panicdna/claude-boris-workflow
/plugin install boris-workflow@claude-boris-workflow
```

## Option B: Install from a local clone

```bash
git clone https://github.com/panicdna/claude-boris-workflow.git
```

Then, inside Claude Code (run from your project):

```text
/plugin marketplace add /absolute/path/to/claude-boris-workflow
/plugin install boris-workflow@claude-boris-workflow
```

If a relative path fails, use the absolute path. Point at the folder that contains
`.claude-plugin/marketplace.json`.

You can also browse and install interactively:

```text
/plugin
```

Find `boris-workflow` in the Discover tab and install it.

## First run

```text
/memory-init          # seed .claude/memory/ in your project
/session-start        # load Memory Bank context
/boris <your task>    # orchestrate end-to-end
```

## Validate before installing

```bash
claude plugin validate /absolute/path/to/claude-boris-workflow
claude plugin validate /absolute/path/to/claude-boris-workflow/plugins/boris-workflow
```

## Verify after installing

```text
/help                 # boris-workflow commands should appear
/boris-workflow:...    # plugin commands are namespaced under the plugin
```

## Troubleshooting

- **Marketplace not found** — make sure you pointed at the folder containing
  `.claude-plugin/marketplace.json`, and prefer an absolute path.
- **Commands missing** — confirm the plugin installed: `/plugin` → Manage tab.
- **Memory Bank commands say "No project context"** — run `/memory-init` first; the Memory Bank
  lives in your project's `.claude/memory/`, not in the plugin.
- **Hook didn't fire** — `scripts/post-edit-reminder.sh` must be executable (`chmod +x`).
