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
- **zoxide/.config/shell/rc.d/** - zoxide init (`50-zoxide.bash`, `50-zoxide.zsh`): `z` and `zi`
- **cliamp/.config/shell/rc.d/** - cliamp completion (`20-cliamp.bash`, `20-cliamp.zsh`)
- **ltree/.local/bin/ltree** - Colorized `tree`-mimicking script used by the FZF Alt-C preview (no Homebrew `tree` dependency)
- **vscode/Library/Application Support/Code/User/settings.json** - VS Code user settings (macOS), including VSCodeVim config mirroring `.vimrc`
- **rule-java/.copilot/instructions/java.instructions.md** - GitHub Copilot instruction for Java design and style
- **rule-java/.claude/rules/java.md** - Claude Code rule for Java design and style

Agent skills (explain-diff, explain-pull-request, create-junit-test, interview, spec, atelier) moved to [davydshtoppel/agent-skills](https://github.com/davydshtoppel/agent-skills). Install them with `npx skills add davydshtoppel/agent-skills -g`; its README describes how to move a machine from the old `skill-*` stow packages.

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
stow --no-folding -t ~ shell fzf omz starship yazi zoxide cliamp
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
- `zoxide/.config/shell/rc.d/{50-zoxide.bash,50-zoxide.zsh}` → `~/.config/shell/rc.d/`
- `cliamp/.config/shell/rc.d/{20-cliamp.bash,20-cliamp.zsh}` → `~/.config/shell/rc.d/`
- `ltree/.local/bin/ltree` → `~/.local/bin/ltree`
- `vscode/Library/Application Support/Code/User/settings.json` → `~/Library/Application Support/Code/User/settings.json`
- `rule-java/.copilot/instructions/java.instructions.md` → `~/.copilot/instructions/java.instructions.md`
- `rule-java/.claude/rules/java.md` → `~/.claude/rules/java.md`

### Apply Individual Packages

To apply only specific configurations:

```bash
stow -t ~ vim                          # Vim configuration only
stow -t ~ ideavim                      # IdeaVim configuration only
stow --no-folding -t ~ starship        # Starship configuration only
stow --no-folding -t ~ omz             # Oh My Zsh configuration only
stow --no-folding -t ~ fzf             # FZF configuration only
stow --no-folding -t ~ yazi            # yazi `y` wrapper only
stow --no-folding -t ~ zoxide          # zoxide `z` / `zi` only
stow --no-folding -t ~ cliamp          # cliamp completion only
stow -t ~ ltree                        # tree-mimicking script for FZF Alt-C preview
stow --no-folding -t ~ vscode          # VS Code settings (macOS)
stow --no-folding -t ~ rule-java       # Java design & style rules (Copilot & Claude Code)
```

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
stow --no-folding -t ~ -D shell fzf omz starship yazi zoxide cliamp
stow --no-folding -t ~ -D rule-java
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
- **Starship:** Uses Gruvbox Dark color palette. `90-starship.bash` / `90-starship.zsh` run `starship init` (needs the `shell` package) and do nothing without starship. They load after the lower-numbered snippets (Oh My Zsh, fzf). Remove any `starship init` line from `.zshrc` / `.bashrc`, and put the loader line at the end of the file, after tools that add prompt hooks (direnv; zoxide comes from `50-zoxide.*`)
- **Shell snippets:** `.zshrc` and `.bashrc` are machine-specific and not in this repo. Add one line at the end of each to load the snippets (bash on macOS starts as a login shell and reads `~/.bash_profile`, so make sure that file sources `.bashrc`):
  `[ -f ~/.config/shell/init.sh ] && . ~/.config/shell/init.sh`
  The loader sources `~/.config/shell/rc.d/*` in name order (`NN-` prefixes set the order). The suffix selects who loads a file: `*.sh` both shells, `*.bash` / `*.zsh` only that shell, `*.darwin.*` / `*.linux.*` only that OS. Other files are ignored. Put machine-only snippets (for example `rc.d/80-local.sh`; keep the prefix below `90-` so Starship still loads after them) there untracked; `--no-folding` keeps `rc.d` a real directory, so they never land in the repo
- **FZF:** `50-fzf.sh` sets the shared options, and `50-fzf.darwin.sh` / `50-fzf.linux.sh` the OS options; they always set them, with or without fzf. `51-fzf.bash` and `51-fzf.zsh` load the key bindings (`fzf --bash` / `fzf --zsh`, fzf 0.48+) and do nothing without fzf. `51-fzf.zsh` loads after `10-omz.zsh` because Oh My Zsh binds Ctrl-R too. Ctrl-Y in Ctrl-R copies the command: `pbcopy` on macOS, OSC 52 on Linux (the terminal sets the clipboard, so it works over ssh and without a desktop; the terminal must support OSC 52). Alt-C previews with `ltree` on macOS and with `tree` on Linux (`sudo apt install tree`)
- **yazi:** `50-yazi.sh` defines `y` in bash and zsh: it runs yazi and, on quit, changes to the directory yazi was in. It always defines `y`, with or without yazi. Remove an old `y()` from `.zshrc` / `.bashrc`: a later definition overrides the snippet
- **zoxide:** `50-zoxide.bash` / `50-zoxide.zsh` run `zoxide init` and do nothing without zoxide. They load after `10-omz.zsh` (compinit, so `z` gets completion) and before `90-starship.*` (Starship adds its prompt hooks last). `50-zoxide.bash` sets `_ZO_DOCTOR=0`: Starship runs zoxide's hook from its own, and zoxide would warn that it cannot find it. Remove the `zoxide init` line from `.zshrc` / `.bashrc`
- **cliamp:** `20-cliamp.bash` / `20-cliamp.zsh` load the completion and do nothing without cliamp. The zsh script calls `compdef`, so it loads after `10-omz.zsh` (which runs compinit). The bash script needs the bash-completion package (`brew install bash-completion@2`), so `20-cliamp.bash` does nothing without it. Remove the `cliamp completion` line from `.zshrc` / `.bashrc`
- **OMZ:** `10-omz.zsh` loads in zsh only. It runs compinit: through Oh My Zsh, or, without `~/.oh-my-zsh`, `compinit -i` itself (unless `compdef` is already defined). So do not run compinit in `.zshrc` too (Docker Desktop adds a block that does), or completion setup runs twice and rebuilds its cache on every start. Keep only the `fpath` line and put it before the loader line
- **ltree:** `ltree/.local/bin/ltree` is a small zsh script mimicking `tree -C` for machines without Homebrew's `tree` (used by `fzf`'s Alt-C preview on macOS via `FZF_ALT_C_OPTS`; Linux uses `tree`). Ensure `~/.local/bin` is on `PATH` in `.zshrc` (e.g. `export PATH="$HOME/.local/bin:$PATH"`) so it can be found
- **VS Code:** macOS only. Stow with `--no-folding` so `~/Library/Application Support/Code/User/` stays a real directory (it holds machine-local state). If a real `settings.json` already exists there, move it away first (stow will not overwrite it). Avoid enabling Settings Sync for `settings.json` alongside stow
