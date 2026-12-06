# AGENTS.md

This file provides guidance to coding agents (Claude Code, GitHub Copilot, and others) when working with code in this repository.

## Overview

This is a personal dotfiles repository containing editor and shell configurations:
- **vim/.vimrc** - Vim editor configuration with plugins and keybindings
- **ideavim/.ideavimrc** - IdeaVim plugin configuration for JetBrains IDEs
- **starship/.config/starship.toml** - Starship shell prompt configuration
- **starship/.config/shell/rc.d/90-starship.bash**, **90-starship.zsh** - `starship init` for bash / zsh, loaded after the other `rc.d` snippets (`90-`)
- **shell/.config/shell/init.sh** - Loader shared by bash and zsh for the snippets in `~/.config/shell/rc.d/`
- **omz/.config/shell/rc.d/10-omz.zsh** - Oh My Zsh plugin list and shell setup (zsh only)
- **vscode/Library/Application Support/Code/User/settings.json** - VS Code user settings (macOS), including VSCodeVim config mirroring `.vimrc`
- **rule-java/.copilot/instructions/java.instructions.md** - GitHub Copilot instruction for Java style conventions
- **rule-java/.claude/rules/java.md** - Claude Code rule for Java style conventions
- **fzf/.config/shell/rc.d/** - FZF options (`50-fzf.sh` shared, `50-fzf.darwin.sh` / `50-fzf.linux.sh` per OS) and key bindings (`51-fzf.bash`, `51-fzf.zsh`)
- **yazi/.config/shell/rc.d/50-yazi.sh** - `y` wrapper for yazi (bash and zsh) that changes to yazi's last directory on quit
- **zoxide/.config/shell/rc.d/50-zoxide.bash**, **50-zoxide.zsh** - `zoxide init` for bash / zsh (`z`, `zi`)
- **cliamp/.config/shell/rc.d/20-cliamp.bash**, **20-cliamp.zsh** - cliamp completion for bash / zsh
- **ltree/.local/bin/ltree** - Colorized `tree`-mimicking zsh script for the FZF Alt-C preview, for machines without Homebrew's `tree`

Agent skills (explain-diff, explain-pull-request, create-junit-test, interview, spec, atelier) live in https://github.com/davydshtoppel/agent-skills and are installed with `npx skills add davydshtoppel/agent-skills -g`.

## Architecture & Key Relationships

### Vim Configuration Structure
The Vim configuration uses vim-plug for plugin management. Plugins are declared in `.vimrc` with `call plug#begin()` and `call plug#end()` blocks. Currently includes:
- `vim-log-highlighting` - Syntax highlighting for log files
- `vim-highlightedyank` - Visual feedback when yanking text
- `vim-commentary` - Comment/uncomment operator
- `nerdtree` - File tree explorer
- `rainbow_csv` - CSV file syntax highlighting
- `fzf` + `fzf.vim` - Fuzzy finder (`:Rg`, `:Files`, `:Buffers`)
- `vim-which-key` - Keybinding hints popup
- `vim-gitgutter` - Git diff signs and hunk operations

### IdeaVim Relationship
The `.ideavimrc` sources `.vimrc` at the top (`source ~/.vimrc`), so they share Vim settings. IdeaVim then adds IDE-specific action mappings that map Vim keybindings to JetBrains IDE actions, and enables the `which-key` and `NERDTree` IdeaVim plugins (which must be installed in the IDE) plus `set ideajoin`.

**Key IDE action mappings:**
- Navigation: `]d`/`[d` for next/previous error, `gi` for go to implementation, `gr` for find usages
- Code actions: `<leader>ca` (show intentions), `<leader>cf` (reformat), `<leader>co` (optimize imports), `<leader>cg` (generate), `<leader>cr` (refactoring menu), `<leader>rn` (rename)
- Windows: `<C-n>` (select in project view), `<C-t>` (activate terminal)
- Debugging: `<leader>t`/`<leader>T` (run), `<leader>d`/`<leader>D` (debug)

### Starship Configuration
Uses a custom Gruvbox Dark color palette with a multi-segment format. Each segment (os, username, directory, git, languages, docker/conda/pixi context, time) has specific styling and positioning. The configuration detects multiple programming languages and shows their versions.

`90-starship.bash` / `90-starship.zsh` run `eval "$(starship init bash|zsh)"` and return early when `starship` is not on `PATH`. The `90-` prefix makes them load after the lower-numbered snippets: Starship sets `PROMPT_COMMAND` (bash) and precmd/preexec hooks (zsh), and `10-omz.zsh` leaves the prompt to it (`ZSH_THEME=""` when Oh My Zsh is installed). Give new snippets, local ones too, a prefix lower than `90-`. The loader line goes at the end of `.bashrc` / `.zshrc`: hooks added after it (direnv; zoxide is now `50-zoxide.*`) would run before `starship_precmd` and break the exit status and duration it shows.

**Installation note:** `stow --no-folding -t ~ starship` (needs the `shell` package).

### rule-java Configuration
Contains Java design and style guidance for code generation tools (replaces the former `rule-gof`: the GoF catalog was dropped in favour of pragmatic design rules):
- **`.copilot/instructions/java.instructions.md`** - GitHub Copilot instruction file with pragmatic design rules, boundary validation, style conventions, JSpecify nullability, and JDK 25 idioms. Applied to Java files.
- **`.claude/rules/java.md`** - Claude Code rule file auto-loaded for Java files. Provides the same style guidance when working in Claude Code.

Both files cover design (idioms over patterns, reuse existing utilities, interfaces as test seams, rule of three), validation at entry points only, logging, import ordering, nullability annotations, the `final` keyword, and JDK 25 idioms (pattern-matching switch, records, sealed types, virtual threads, `ScopedValue`).

**Installation note:** When stowing rule-java, use `--no-folding` to create file-level symlinks: `stow --no-folding -t ~ rule-java`. This allows other rules to coexist in `~/.claude/rules/` and `~/.copilot/instructions/`.

### vscode Configuration
Contains VS Code user configuration for macOS:
- **`Library/Application Support/Code/User/settings.json`** - Gruvbox theme, editor options, VSCodeVim settings (space leader, `jj` → Esc, `<leader>c*`/`<leader>f*` mappings matching `.ideavimrc`), and language formatter settings.

Not shared on purpose: `mcp.json`, `chatLanguageModels.json`, workspace files, and all machine-local state in the `User/` directory (History, globalStorage, workspaceStorage, sync, profiles).

**Installation note:** `stow --no-folding -t ~ vscode` — `--no-folding` is required so `~/Library/Application Support/Code/User/` stays a real directory. Move any existing real `settings.json` away first, otherwise stow refuses.

### shell Configuration
A loader for shell snippets that other packages drop into `~/.config/shell/rc.d/` (conf.d layout). `.bashrc` and `.zshrc` are machine-specific and stay out of the repo; each gets one line by hand, at the end of the file (Starship must init last):
```sh
[ -f ~/.config/shell/init.sh ] && . ~/.config/shell/init.sh
```
- **`shell/.config/shell/init.sh`** - Sources `~/.config/shell/rc.d/*` in name order. The suffix selects who loads a file: `*.sh` bash and zsh, `*.bash` / `*.zsh` only that shell, `*.darwin.*` / `*.linux.*` only that OS (from `$OSTYPE`). Other files are ignored.

**Design constraints (keep them when editing):**
- **Keep it small** (about 8 lines). No edge-case code for options like `failglob` or an empty `rc.d`.
- **Top level, not a function.** Snippets must keep their variables, options and `declare`/`typeset` effects (zsh `local_options` and bash `declare` would be function-scoped).
- **Bash 3.2 and zsh compatible.**
- **Order by prefix:** `10-` for frameworks that set key bindings (Oh My Zsh, which also runs compinit), `20-` for completions that need `compdef` (cliamp), `50-` for tools that override them (fzf), `90-` for the prompt (Starship), which must load after every other snippet; local snippets use a numbered name too (`80-local.sh`). Snippets must be safe to load without their tool: only code that runs the tool checks for it (`command -v … || return 0`); plain `export`s need no check, because the tool can come on `PATH` later in the rc file.
- **No shell or OS checks in snippets.** Put shell-specific code in a `.bash` / `.zsh` file and OS-specific code in a `.darwin.*` / `.linux.*` file; the loader does the selection. Shared code goes in a `.sh` file with a lower prefix than its shell-specific files (for example `50-fzf.sh` and `50-fzf.darwin.sh` / `50-fzf.linux.sh`, then `51-fzf.bash` / `51-fzf.zsh`).
- **A package owns its files in `rc.d/`**, named `NN-<package>.<suffix>`; it never edits `init.sh`.

**Installation note:** `stow --no-folding -t ~ shell`. `--no-folding` is required for `shell`, `fzf`, `omz`, `starship`, `yazi`, `zoxide` and `cliamp`: it keeps `~/.config/shell/rc.d` a real directory, so several packages share it and untracked machine-only snippets (for example `rc.d/80-local.sh`) never land in the repo.

### omz Configuration
Contains portable Oh My Zsh plugin list:
- **`omz/.config/shell/rc.d/10-omz.zsh`** - Loaded by the `shell` loader in zsh only. If `~/.oh-my-zsh` exists (and `ZSH` is not already set), sets `ZSH`, an empty `ZSH_THEME` (the prompt is handled by Starship), and the `plugins` array, then sources `oh-my-zsh.sh`, which runs compinit. Without Oh My Zsh it only runs `compinit -i` (if `compdef` is not defined yet), so later snippets (cliamp, zoxide) can call `compdef`. Manages all built-in and custom plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`) in one place; header comments list the clone commands for custom plugins. Loads before `51-fzf.zsh`: Oh My Zsh binds Ctrl-R, and fzf must bind it last.

**Installation note:** `stow --no-folding -t ~ omz` (needs the `shell` package).

### fzf Configuration
Contains FZF shell integration and key binding options:
- **`fzf/.config/shell/rc.d/50-fzf.sh`** - Every OS and shell. Sets `FZF_DEFAULT_OPTS` (`--style full`) and `FZF_CTRL_T_OPTS` (preview via `fzf-preview.sh`).
- **`50-fzf.darwin.sh`** - macOS. `FZF_CTRL_R_OPTS` (Ctrl-Y copies the command with `pbcopy`) and `FZF_ALT_C_OPTS` (preview with `ltree -C`).
- **`50-fzf.linux.sh`** - Linux. `FZF_CTRL_R_OPTS` (Ctrl-Y copies the command with OSC 52: `printf '\033]52;c;%s\a' <base64> > /dev/tty`, so the terminal sets the clipboard over ssh and without a desktop) and `FZF_ALT_C_OPTS` (preview with `tree -C`; needs `tree`).
- **`fzf/.config/shell/rc.d/51-fzf.bash`**, **`51-fzf.zsh`** - Key bindings and completion: `eval "$(fzf --bash)"` / `source <(fzf --zsh)` (fzf 0.48+). They load after the `50-` files, so the options are set first.

Only `51-fzf.bash` / `51-fzf.zsh` return early when `fzf` is not on `PATH`. The `50-` files always export the options: `~/.fzf/install` puts fzf on `PATH` later in the rc file, and its `~/.fzf.zsh` / `~/.fzf.bash` still read them. Never add code that runs fzf to a `50-` file. On macOS, `FZF_ALT_C_OPTS` invokes `ltree -C {}`; see the `ltree` Configuration section below for the bundled replacement script this repo provides for machines without a real `tree` binary.

**Installation note:** `stow --no-folding -t ~ fzf` (needs the `shell` package).

### yazi Configuration
- **`yazi/.config/shell/rc.d/50-yazi.sh`** - Every shell and OS. Defines `y()`, the standard yazi wrapper: it runs `yazi --cwd-file=<tmp>` and, on quit, `cd`s to the directory yazi was in. No yazi check: defining the function does not run yazi. No key binding.

**Installation note:** `stow --no-folding -t ~ yazi` (needs the `shell` package). Remove an old `y()` from `.zshrc` / `.bashrc`: a later definition overrides the snippet.

### zoxide Configuration
- **`zoxide/.config/shell/rc.d/50-zoxide.bash`**, **`50-zoxide.zsh`** - `eval "$(zoxide init bash|zsh)"`; return early when `zoxide` is not on `PATH`. `50-` puts them after `10-omz.zsh` (compinit, so `z` gets completion) and before `90-starship.*`: zoxide adds a prompt hook (`chpwd` in zsh, `PROMPT_COMMAND` in bash), and Starship must add its own last. In bash, Starship moves `PROMPT_COMMAND` into `STARSHIP_PROMPT_COMMAND` and runs it itself; zoxide's doctor then cannot find its hook and warns on the first `z`, so `50-zoxide.bash` sets `_ZO_DOCTOR=0`.

**Installation note:** `stow --no-folding -t ~ zoxide` (needs the `shell` package). Remove the `zoxide init` line from `.zshrc` / `.bashrc`.

### cliamp Configuration
- **`cliamp/.config/shell/rc.d/20-cliamp.zsh`** - `source <(cliamp completion zsh)`. The script calls `compdef`, so it loads after `10-omz.zsh`, which runs compinit. Returns early when `cliamp` is not on `PATH`.
- **`20-cliamp.bash`** - `eval "$(cliamp completion bash)"`. `eval`, not `source <(…)`: bash 3.2 cannot source a process substitution. The script needs the bash-completion package (`_get_comp_words_by_ref`), so the snippet returns early without it.

Only `10-omz.zsh` runs compinit (Oh My Zsh does it; without Oh My Zsh, `compinit -i` runs there when `compdef` is not defined yet); `.zshrc` must not run it too (Docker Desktop adds a block that does). Two compinit calls with different `fpath` rebuild the completion cache on every start (about 1 s).

**Installation note:** `stow --no-folding -t ~ cliamp` (needs the `shell` package). Remove the `cliamp completion` line from `.zshrc` / `.bashrc`.

### ltree Configuration
Contains a self-contained zsh script that mimics enough of `tree`'s behavior to serve as a drop-in for `fzf`'s Alt-C preview on machines without `tree` installed (and where installing it via Homebrew is not an option):
- **`ltree/.local/bin/ltree`** - Recursive directory walker using zsh glob qualifiers (no `find` dependency). Prints Unicode box-drawing branches (`├──`, `└──`, `│`) and a final `N directories, M files` summary line, matching `tree`'s default output shape.

Supported flags: `-C` (colorize output — directories bold blue, executables bold green, symlinks cyan, broken symlinks red), `-a` (show dotfiles), `-d` (directories only), `-L <n>` (depth limit), `--dirsfirst` (list directories before files per level). Unrecognized flags are ignored rather than erroring. Traps `SIGPIPE` so it exits cleanly when truncated by `| head -200`. This is intentionally minimal — not a full `tree` reimplementation (no `-I`/`-P` filters, no `-h`/`-s` sizes, no `--gitignore`; symlinked directories are shown but never followed).

**Installation note:** `stow -t ~ ltree` — no `--no-folding` needed. Ensure `~/.local/bin` is on `PATH` (e.g. `export PATH="$HOME/.local/bin:$PATH"` in `.zshrc`) so `ltree` can be found.

## Important Configuration Details

### Vim Leader Key
- Leader key is space (`let mapleader = " "`)
- Timeout on key sequences: 500 ms (`set timeout timeoutlen=500`)
- `jj` in insert mode → `<Esc>` (`inoremap jj <Esc>`)
- Applies to both Vim and IdeaVim configurations

### Vim Settings
- Tabs: 2 spaces, expanded tabs, no shift rounding
- Searching: case-insensitive by default, smart case matching, inline search
- Navigation: 5 lines scroll offset, relative line numbers, match highlighting
- `.sdkmanrc` files are treated as Java properties files
- Clipboard: on Linux, `osc52` is added last to `clipmethod`, with detection forced and paste off (Vim would block). Not on macOS: there it would replace the system clipboard

### NERDTree Configuration
- File tree not hijacked by netrw (`NERDTreeHijackNetrw=0`)
- Keybindings:
  - `<C-n>` - Open NERDTree
  - `<C-t>` - Toggle NERDTree
  - `<C-f>` - Find current file in tree
  - `<leader>n` - Focus NERDTree window
- Hidden files shown (`NERDTreeShowHidden=1`)

### Other Vim Keybindings
- `<leader>h` - Clear search highlight
- FZF: `<leader>r` (ripgrep), `<C-p>` (files), `<C-b>` (buffers)
- GitGutter: `<leader>gp`/`gs`/`gu` (preview/stage/undo hunk), `<leader>gn`/`gP` (next/previous hunk)
- which-key: `<leader>?` shows keybindings; descriptions live in `g:which_key_map` — update it when adding mappings

## Working With These Configurations

### Testing Configuration Changes
- Shell snippets: stow into a throwaway target (`stow --no-folding -t "$tmp" shell fzf omz starship yazi zoxide cliamp`), then run `HOME="$tmp" /bin/bash --norc -ic '. ~/.config/shell/init.sh'` and `HOME="$tmp" /bin/zsh -fic '. ~/.config/shell/init.sh'`. Use interactive shells: fzf sets up nothing in a non-interactive one. Test macOS bash 3.2 too
- Vim: Test changes by reloading with `:source ~/.vimrc`
- IdeaVim: Changes typically take effect after IDE restart or manual plugin refresh
- Starship: Test with `starship prompt` or check the prompt in a new shell session

### Adding New Vim Plugins
1. Add plugin line in vim-plug block: `Plug 'author/plugin-name'`
2. Run `:PlugInstall` in Vim
3. Configure keybindings or settings below the plug#end() block
4. Both Vim and IdeaVim will load the plugin (IdeaVim has its own plugin selection)

### Modifying IdeaVim Mappings
- Reference available actions at https://jb.gg/abva4t
- Most IDE actions are mapped in comments showing the action name
- Some mappings are commented out (e.g., breakpoint toggle `\b`)

## Repository Conventions
- Each top-level directory is a stow package; its internal layout mirrors the target path under `~`.
- Rules exist in paired Claude Code (`.claude/rules/`) and GitHub Copilot (`.copilot/instructions/`) variants — keep both in sync when changing either. Skills belong in the agent-skills repo, not here.
- When adding or changing a package, update `README.md` (contents, stow commands, symlink list) and this file.

## External Documentation References
- Vim documentation: `:help` in Vim
- IdeaVim plugins: https://jb.gg/ideavim-plugins
- IdeaVim actions: https://jb.gg/abva4t
- Starship config: https://starship.rs/config-schema.json
- Gruvbox theme: https://github.com/morhetz/gruvbox
