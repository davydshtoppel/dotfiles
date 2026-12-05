# Dotfiles

Personal configuration files for editor and shell environments.

## Contents

- **vim/.vimrc** - Vim editor configuration with plugins and keybindings
- **ideavim/.ideavimrc** - IdeaVim plugin configuration for JetBrains IDEs
- **starship/.config/starship.toml** - Starship shell prompt configuration; **starship/.config/shell/rc.d/** - prompt init (`90-starship.bash`, `90-starship.zsh`)
- **shell/.config/shell/init.sh** - Loader shared by bash and zsh: sources the snippets in `~/.config/shell/rc.d/` that match the current shell and OS
- **omz/.config/shell/rc.d/10-omz.zsh** - Oh My Zsh plugin list and shell setup (zsh only)
- **fzf/.config/shell/rc.d/** - FZF options (`50-fzf.sh` shared, `50-fzf.darwin.sh` / `50-fzf.linux.sh` per OS) and key bindings (`51-fzf.bash`, `51-fzf.zsh`)
- **yazi/.config/shell/rc.d/50-yazi.sh** - `y` wrapper for yazi that changes to yazi's last directory on quit (bash and zsh)
- **ltree/.local/bin/ltree** - Colorized `tree`-mimicking script used by the FZF Alt-C preview (no Homebrew `tree` dependency)
- **vscode/Library/Application Support/Code/User/settings.json** - VS Code user settings (macOS), including VSCodeVim config mirroring `.vimrc`
- **rule-java/.copilot/instructions/java.instructions.md** - GitHub Copilot instruction for Java design and style
- **rule-java/.claude/rules/java.md** - Claude Code rule for Java design and style
- **skill-explain-diff/.claude/skills/explain-diff/SKILL.md** - Claude Code `/explain-diff` skill for analyzing changes between branches
- **skill-explain-diff/.agents/skills/explain-diff/SKILL.md** - GitHub Copilot equivalent for branch diff analysis
- **skill-explain-pull-request/.claude/skills/explain-pull-request/SKILL.md** - Claude Code `/explain-pull-request` skill for analyzing a PR/MR by number
- **skill-explain-pull-request/.agents/skills/explain-pull-request/SKILL.md** - GitHub Copilot equivalent for PR analysis
- **skill-create-junit-test/.agents/skills/create-junit-test/SKILL.md** - `/create-junit-test` skill for JUnit 5 test generation, shared by Claude Code and GitHub Copilot (`.claude/skills/create-junit-test/SKILL.md` is a symlink to it)
- **skill-interview/.agents/skills/interview/SKILL.md** - `/interview` skill ("interview me") that asks you about open decisions before a spec, issue or implementation, shared by Claude Code and GitHub Copilot (`.claude/skills/interview/SKILL.md` is a symlink to it)
- **skill-spec/.agents/skills/spec/SKILL.md** - `/spec` skill that writes or updates a spec (goal, scope, non-goals, Given/When/Then acceptance criteria, open questions), shared by Claude Code and GitHub Copilot (`.claude/skills/spec/SKILL.md` is a symlink to it)
- **skill-atelier/.agents/skills/atelier/** - `/atelier` atelier skill shared by Claude Code and GitHub Copilot (explore → your decisions → plan → implement → review with two approval checkpoints): `SKILL.md` (orchestrator + planner) and the subagent prompts `explorer.md`, `implementer.md`, `reviewer.md` (`.claude/skills/atelier` is a symlink to the folder)
- **skill-atelier/.agents/skills/atelier/scripts/atelier** - bash script (3.2 compatible) in the skill folder that does the atelier's deterministic bookkeeping (state, usage ledger, validate, gates, verify runs, diffs, report); `tests/atelier.test.sh` is its smoke test

## Installation

These dotfiles are managed with [stow](https://www.gnu.org/software/stow/), which creates symbolic links from the dotfiles directory to your home directory.

### Prerequisites

Install stow:
```bash
# macOS
brew install stow

# Linux (Ubuntu/Debian)
sudo apt-get install stow
```

### Apply Dotfiles

Since this repository is typically cloned to a location other than the home directory, use stow with the `-t` flag to specify your home directory as the target:

```bash
cd /path/to/dotfiles
stow -t ~ vim ideavim ltree
stow --no-folding -t ~ shell fzf omz starship yazi
stow --no-folding -t ~ skill-explain-diff skill-explain-pull-request skill-create-junit-test skill-interview skill-spec
stow --no-folding -t ~ skill-atelier
stow --no-folding -t ~ vscode   # macOS only
```

This creates symbolic links for:
- `vim/.vimrc` → `~/.vimrc`
- `ideavim/.ideavimrc` → `~/.ideavimrc`
- `starship/.config/starship.toml` → `~/.config/starship.toml`
- `starship/.config/shell/rc.d/{90-starship.bash,90-starship.zsh}` → `~/.config/shell/rc.d/`
- `shell/.config/shell/init.sh` → `~/.config/shell/init.sh`
- `omz/.config/shell/rc.d/10-omz.zsh` → `~/.config/shell/rc.d/10-omz.zsh`
- `fzf/.config/shell/rc.d/{50-fzf.sh,50-fzf.darwin.sh,50-fzf.linux.sh,51-fzf.bash,51-fzf.zsh}` → `~/.config/shell/rc.d/`
- `yazi/.config/shell/rc.d/50-yazi.sh` → `~/.config/shell/rc.d/50-yazi.sh`
- `ltree/.local/bin/ltree` → `~/.local/bin/ltree`
- `vscode/Library/Application Support/Code/User/settings.json` → `~/Library/Application Support/Code/User/settings.json`
- `rule-java/.copilot/instructions/java.instructions.md` → `~/.copilot/instructions/java.instructions.md`
- `rule-java/.claude/rules/java.md` → `~/.claude/rules/java.md`
- `skill-explain-diff/.claude/skills/explain-diff/SKILL.md` → `~/.claude/skills/explain-diff/SKILL.md`
- `skill-explain-diff/.agents/skills/explain-diff/SKILL.md` → `~/.agents/skills/explain-diff/SKILL.md`
- `skill-explain-pull-request/.claude/skills/explain-pull-request/SKILL.md` → `~/.claude/skills/explain-pull-request/SKILL.md`
- `skill-explain-pull-request/.agents/skills/explain-pull-request/SKILL.md` → `~/.agents/skills/explain-pull-request/SKILL.md`
- `skill-create-junit-test/.claude/skills/create-junit-test/SKILL.md` (symlink to the `.agents` file) → `~/.claude/skills/create-junit-test/SKILL.md`
- `skill-create-junit-test/.agents/skills/create-junit-test/SKILL.md` → `~/.agents/skills/create-junit-test/SKILL.md`
- `skill-interview/.claude/skills/interview/SKILL.md` (symlink to the `.agents` file) → `~/.claude/skills/interview/SKILL.md`
- `skill-interview/.agents/skills/interview/SKILL.md` → `~/.agents/skills/interview/SKILL.md`
- `skill-spec/.claude/skills/spec/SKILL.md` (symlink to the `.agents` file) → `~/.claude/skills/spec/SKILL.md`
- `skill-spec/.agents/skills/spec/SKILL.md` → `~/.agents/skills/spec/SKILL.md`
- `skill-atelier/.claude/skills/atelier` (symlink to the `.agents` folder) → `~/.claude/skills/atelier`
- `skill-atelier/.agents/skills/atelier/{SKILL,explorer,implementer,reviewer}.md` and `scripts/atelier` → `~/.agents/skills/atelier/` (`tests/` is not linked, see `.stow-local-ignore`)

### Apply Individual Packages

To apply only specific configurations:

```bash
stow -t ~ vim                          # Vim configuration only
stow -t ~ ideavim                      # IdeaVim configuration only
stow --no-folding -t ~ starship        # Starship configuration only
stow --no-folding -t ~ omz             # Oh My Zsh configuration only
stow --no-folding -t ~ fzf             # FZF configuration only
stow --no-folding -t ~ yazi            # yazi `y` wrapper only
stow -t ~ ltree                        # tree-mimicking script for FZF Alt-C preview
stow --no-folding -t ~ vscode          # VS Code settings (macOS)
stow --no-folding -t ~ rule-java       # Java design & style rules (Copilot & Claude Code)
stow --no-folding -t ~ skill-explain-diff           # Branch diff analysis skill (Copilot & Claude Code)
stow --no-folding -t ~ skill-explain-pull-request   # PR analysis skill (Copilot & Claude Code)
stow --no-folding -t ~ skill-create-junit-test      # JUnit test generation skill (Copilot & Claude Code)
stow --no-folding -t ~ skill-interview              # Interview skill (Copilot & Claude Code)
stow --no-folding -t ~ skill-spec                   # Spec skill (Copilot & Claude Code)
stow --no-folding -t ~ skill-atelier       # atelier skill (Copilot & Claude Code)
```

### Migrating Copilot skills to ~/.agents/skills

Copilot skills (`skill-explain-diff`, `skill-explain-pull-request`, `skill-create-junit-test`) used to be stowed into `~/.copilot/skills/`; they now go to `~/.agents/skills/`, which Copilot and other harnesses read. On a machine stowed with the old layout, `git pull` leaves dangling links, so `stow -D` can no longer find them. Clean up and restow:

```bash
find ~/.copilot/skills -type l -lname '*dotfiles/skill-*' -delete   # dangling links into this repo
find ~/.copilot/skills -mindepth 1 -type d -empty -delete
rmdir ~/.copilot/skills 2>/dev/null
# move aside any real ~/.agents/skills/<name> directory that stow reports as a conflict
stow -R --no-folding -t ~ skill-explain-diff skill-explain-pull-request skill-create-junit-test
```

Use `--no-folding` so `~/.agents/skills/` stays a real directory shared with `npx skills` installs.

### Migrating fzf and omz to ~/.config/shell

`fzf` and `omz` used to stow `~/.fzfrc` and `~/.omzrc`, sourced from `.zshrc` (or `.bashrc`). They are now snippets in `~/.config/shell/rc.d/`, loaded by the `shell` package. After `git pull` the old links are dangling. Clean up and restow:

```bash
for f in ~/.fzfrc ~/.omzrc; do [ -L "$f" ] && [ ! -e "$f" ] && rm "$f"; done   # dangling links only
stow --no-folding -t ~ shell fzf omz
```

Then, in each `.zshrc` and `.bashrc`, replace the `~/.fzfrc` and `~/.omzrc` lines with the loader line (see Shell snippets below), at the end of the file (Starship must set up the prompt last).

### Migrating starship init to ~/.config/shell

The `starship init` line used to live in each `.zshrc` and `.bashrc`. It is now `rc.d/90-starship.{bash,zsh}`. Restow with `--no-folding` and check that `~/.config` is a real directory, not a link into this repo:

```bash
stow -D -t ~ starship
stow --no-folding -t ~ starship
[ -L ~/.config ] && echo "~/.config is a link: unstow, mkdir ~/.config, restow"
```

Then, in each `.zshrc` and `.bashrc`, remove the `eval "$(starship init …)"` line (or the prompt is set up twice) and move the loader line to the end of the file, where the `starship init` line was. Starship must init after every tool that adds a prompt hook (direnv, zoxide, terminal integrations); otherwise the prompt shows the wrong exit status and duration.

### Remove Dotfiles

To remove all symlinks:

```bash
stow -t ~ -D vim ideavim ltree
stow --no-folding -t ~ -D shell fzf omz starship yazi
stow --no-folding -t ~ -D rule-java
stow --no-folding -t ~ -D skill-explain-diff skill-explain-pull-request skill-create-junit-test skill-interview skill-spec
stow --no-folding -t ~ -D skill-atelier
stow --no-folding -t ~ -D vscode
```

Or remove individual packages:

```bash
stow -t ~ -D vim          # Remove Vim configuration
```

## Configuration Notes

- **Vim leader key:** Space
- **`jj` in insert mode:** exits to normal mode (maps to `<Esc>`); works with `set timeout timeoutlen=500`
- **Vim clipboard:** on Linux over ssh or without X, `"+y` copies via OSC 52 (Vim 9.1 `osc52` package; the terminal must support it). `"+p` pastes nothing there: paste with the terminal. macOS is unchanged
- **IdeaVim:** Sources `.vimrc`, so shares Vim settings with IDE-specific action mappings on top
- **Starship:** Uses Gruvbox Dark color palette. `90-starship.bash` / `90-starship.zsh` run `starship init` (needs the `shell` package) and do nothing without starship. They load after the lower-numbered snippets (Oh My Zsh, fzf). Remove any `starship init` line from `.zshrc` / `.bashrc`, and put the loader line at the end of the file, after tools that add prompt hooks (direnv, zoxide)
- **Shell snippets:** `.zshrc` and `.bashrc` are machine-specific and not in this repo. Add one line at the end of each to load the snippets (bash on macOS starts as a login shell and reads `~/.bash_profile`, so make sure that file sources `.bashrc`):
  `[ -f ~/.config/shell/init.sh ] && . ~/.config/shell/init.sh`
  The loader sources `~/.config/shell/rc.d/*` in name order (`NN-` prefixes set the order). The suffix selects who loads a file: `*.sh` both shells, `*.bash` / `*.zsh` only that shell, `*.darwin.*` / `*.linux.*` only that OS. Other files are ignored. Put machine-only snippets (for example `rc.d/80-local.sh`; keep the prefix below `90-` so Starship still loads after them) there untracked; `--no-folding` keeps `rc.d` a real directory, so they never land in the repo
- **FZF:** `50-fzf.sh` sets the shared options, and `50-fzf.darwin.sh` / `50-fzf.linux.sh` the OS options; they always set them, with or without fzf. `51-fzf.bash` and `51-fzf.zsh` load the key bindings (`fzf --bash` / `fzf --zsh`, fzf 0.48+) and do nothing without fzf. `51-fzf.zsh` loads after `10-omz.zsh` because Oh My Zsh binds Ctrl-R too. Ctrl-Y in Ctrl-R copies the command: `pbcopy` on macOS, OSC 52 on Linux (the terminal sets the clipboard, so it works over ssh and without a desktop; the terminal must support OSC 52). Alt-C previews with `ltree` on macOS and with `tree` on Linux (`sudo apt install tree`)
- **yazi:** `50-yazi.sh` defines `y` in bash and zsh: it runs yazi and, on quit, changes to the directory yazi was in. It always defines `y`, with or without yazi. Remove an old `y()` from `.zshrc` / `.bashrc`: a later definition overrides the snippet
- **OMZ:** `10-omz.zsh` loads in zsh only and does nothing without `~/.oh-my-zsh`
- **ltree:** `ltree/.local/bin/ltree` is a small zsh script mimicking `tree -C` for machines without Homebrew's `tree` (used by `fzf`'s Alt-C preview on macOS via `FZF_ALT_C_OPTS`; Linux uses `tree`). Ensure `~/.local/bin` is on `PATH` in `.zshrc` (e.g. `export PATH="$HOME/.local/bin:$PATH"`) so it can be found
- **VS Code:** macOS only. Stow with `--no-folding` so `~/Library/Application Support/Code/User/` stays a real directory (it holds machine-local state). If a real `settings.json` already exists there, move it away first (stow will not overwrite it). Avoid enabling Settings Sync for `settings.json` alongside stow
- **skill-interview:** Say "interview me" together with your task (for example "interview me, then write the Jira issue for X"). The skill asks first, then continues your task; the other skill or the request defines the output format. Without a follow-up task, the confirmed list of decisions is the result
- **skill-spec:** Say "write the spec for X" or run `/spec <task>`. It writes the spec from the conversation, a note, an issue or an existing spec and never asks questions: missing decisions go to Open questions. To be asked first, say "interview me, then write the spec for X". Name a target (file path, Jira) in the request, or it shows the spec and offers to save it
- **skill-atelier:** Entry point is the `atelier` skill on both platforms: `/atelier <task>`, or any message that says "atelier" (for example `atelier: <task>`). Other skills can start it too (for example a git-workflow skill: ticket → branch → atelier → PR). Interactive only. Flow: explore (light model) → your decisions (asked by the main session) → plan (main session on Opus, plus a cheap plan gate) → **checkpoint 1** → baseline verify → implement (mid) → gates (scope, planned tests present, no weakened tests) → verify (+ lint) → review (strong, diff only, once; after a review fix, one focused recheck of the fix diff) → **checkpoint 2** → full suite on accept (or abort and discard the changes). The main session plans, so the skill pins `model: opus`; it warns in one line if the session does not run on an Opus-class model. Subagents are general-purpose subagents that read their prompt file from the skill folder; the orchestrator sets the model on each start: explorer `haiku` / `gpt-6-luna`, implementer `sonnet` / `claude-sonnet-5.5`, reviewer `opus` / `claude-opus-5.5` (Claude Code / Copilot; edit the table in `SKILL.md` for your subscription). A preflight stops the run if no subagent tool exists (VS Code needs the `agent` tool), and a subagent file without a `usage.md` row is rejected. All deterministic bookkeeping (`state.md`/`usage.md` writes, handoff validation, plan gate, gates, verify/lint runs with a 570 s time limit and a full-suite run with a 3600 s limit (Claude Code runs it in the background), snapshot and review diffs, baseline comparison, usage report) is done by the script `scripts/atelier` in the skill folder, so the orchestrator only routes on its exit codes. The orchestrator calls it by absolute path; no `PATH` setup is needed. The preflight stops the run if the script is missing. To be interviewed before explore, say "interview me, atelier: <task>": the `interview` skill asks first and then starts the atelier, which does not ask the settled decisions again. The skill has no `allowed-tools` (the platforms use different tool names). To avoid a permission prompt on every script call in Claude Code, add to `permissions.allow` in `~/.claude/settings.json`: `Bash(~/.claude/skills/atelier/scripts/atelier *)` and the same rule with your absolute home path (`Bash(/Users/<you>/.claude/skills/atelier/scripts/atelier *)`), `Bash(git --no-pager status *)`, `Bash(git --no-pager rev-parse *)`, `Bash(git --no-pager diff *)`, `Edit(.atelier/**)`. A usage ledger (`usage.md`: one row per subagent start and per verify/lint/full-suite run) is summarized at the end of a run: per-agent totals, retry/deviation/fix counts, command results. Tokens are approximate; on Copilot only model and measured duration are logged (tokens via `/usage`). Runs are stored in `<project>/.atelier/runs/<id>/` (added to `.git/info/exclude`) and can be continued with `resume <id>`. No per-project config: the verify command is auto-detected each run. The atelier knows nothing about tickets, branches, commits or PRs: it leaves the changes uncommitted in the worktree, so combine it with your own skills (for example a git-workflow skill that creates the branch and commits). **Moving from the agent-file layout** (`~/.claude/agents/atelier-*.md`, `~/.copilot/agents/atelier-*.agent.md`): after you pull, the old links are dangling and `~/.claude/skills/atelier` is still a real folder, so stow reports a conflict. Remove them, then restow: `find ~/.claude/agents ~/.copilot/agents -maxdepth 1 -name 'atelier-*' -type l ! -exec test -e {} \; -delete; rm -f ~/.claude/skills/atelier/SKILL.md ~/.local/bin/atelier; rmdir ~/.claude/skills/atelier`, then `stow --no-folding -t ~ skill-atelier`.
