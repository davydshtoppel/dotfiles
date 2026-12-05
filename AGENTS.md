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
- **skill-explain-diff/.claude/skills/explain-diff/SKILL.md** - Claude Code `/explain-diff` skill for analyzing changes between branches
- **skill-explain-diff/.agents/skills/explain-diff/SKILL.md** - GitHub Copilot equivalent for branch diff analysis
- **skill-explain-pull-request/.claude/skills/explain-pull-request/SKILL.md** - Claude Code `/explain-pull-request` skill for analyzing a PR/MR by number
- **skill-explain-pull-request/.agents/skills/explain-pull-request/SKILL.md** - GitHub Copilot equivalent for PR analysis
- **skill-create-junit-test/.agents/skills/create-junit-test/SKILL.md** - `/create-junit-test` skill for generating JUnit 5 tests, shared by Claude Code and GitHub Copilot (`.claude/skills/create-junit-test/SKILL.md` is a symlink to it)
- **skill-interview/.agents/skills/interview/SKILL.md** - `/interview` skill that asks the user about open decisions before a spec, issue or implementation, shared by Claude Code and GitHub Copilot (`.claude/skills/interview/SKILL.md` is a symlink to it)
- **skill-spec/.agents/skills/spec/SKILL.md** - `/spec` skill that writes or updates a spec (what to build, not how) from the conversation, a note, an issue or an existing spec, shared by Claude Code and GitHub Copilot (`.claude/skills/spec/SKILL.md` is a symlink to it)
- **fzf/.config/shell/rc.d/** - FZF options (`50-fzf.sh` shared, `50-fzf.darwin.sh` / `50-fzf.linux.sh` per OS) and key bindings (`51-fzf.bash`, `51-fzf.zsh`)
- **yazi/.config/shell/rc.d/50-yazi.sh** - `y` wrapper for yazi (bash and zsh) that changes to yazi's last directory on quit
- **ltree/.local/bin/ltree** - Colorized `tree`-mimicking zsh script for the FZF Alt-C preview, for machines without Homebrew's `tree`
- **skill-atelier/.agents/skills/atelier/** - `/atelier` atelier skill shared by Claude Code and GitHub Copilot: `SKILL.md` (orchestrator + planner) and the subagent prompts `explorer.md`, `implementer.md`, `reviewer.md` (`.claude/skills/atelier` is a symlink to the folder)
- **skill-atelier/.agents/skills/atelier/scripts/atelier** - bash script in the skill folder with the atelier's deterministic bookkeeping; **skill-atelier/tests/atelier.test.sh** - its smoke test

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

`90-starship.bash` / `90-starship.zsh` run `eval "$(starship init bash|zsh)"` and return early when `starship` is not on `PATH`. The `90-` prefix makes them load after the lower-numbered snippets: Starship sets `PROMPT_COMMAND` (bash) and precmd/preexec hooks (zsh), and `10-omz.zsh` leaves the prompt to it (`ZSH_THEME=""` when Oh My Zsh is installed). Give new snippets, local ones too, a prefix lower than `90-`. The loader line goes at the end of `.bashrc` / `.zshrc`: hooks added after it (direnv, zoxide) would run before `starship_precmd` and break the exit status and duration it shows.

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

### skill-explain-diff Configuration
Contains a user-invoked skill for analyzing code changes between two branches:
- **`.claude/skills/explain-diff/SKILL.md`** - Claude Code `/explain-diff` slash command. Takes a feature branch (required) and optional base branch (defaults to current branch). Uses pure git to compute the diff, then produces an overview, a Mermaid diagram of affected components, and a categorized analysis (design, performance, complexity, concurrency, clean code) with a final result verdict. Handles already-merged branches by detecting ancestry and using the merge commit's first parent as the effective base.
- **`.agents/skills/explain-diff/SKILL.md`** - GitHub Copilot (and other `.agents`-aware harnesses) skill with equivalent workflow.

All git commands use `git --no-pager` to prevent interactive pager prompts.

**Installation note:** When stowing skill-explain-diff, use `--no-folding` so `~/.claude/skills/` and `~/.agents/skills/` (where `npx skills` installs too) stay real directories (otherwise stow symlinks the whole directory into the repo and Claude Code writes its synced skills there): `stow --no-folding -t ~ skill-explain-diff`.

### skill-explain-pull-request Configuration
Contains a user-invoked skill for analyzing a pull request or merge request by number:
- **`.claude/skills/explain-pull-request/SKILL.md`** - Claude Code `/explain-pull-request` slash command. Accepts a PR/MR number and optional base branch. Fetches the PR source branch via remote refs (tries GitHub/Gitea, then Bitbucket Server, then GitLab), resolves the target branch, then delegates to the `explain-diff` skill via the Skill tool — no `gh` CLI required.
- **`.agents/skills/explain-pull-request/SKILL.md`** - GitHub Copilot (and other `.agents`-aware harnesses) skill with equivalent workflow.

Both files try three ref conventions in order: `refs/pull/${N}/head` (GitHub/Gitea/Forgejo), `refs/pull-requests/${N}/from` (Bitbucket Server/Data Center), `refs/merge-requests/${N}/head` (GitLab).

Merged PR handling: ancestry check detects merge-commit merges; `MERGE_COMMIT^1` is used as the effective base. Squash/rebase merges are unaffected (original commits are not ancestors). All fetch commands use `GIT_TERMINAL_PROMPT=0`; `git remote show` uses `-n` (no network access).

**Installation note:** When stowing skill-explain-pull-request, use `--no-folding` so `~/.claude/skills/` and `~/.agents/skills/` (where `npx skills` installs too) stay real directories (otherwise stow symlinks the whole directory into the repo and Claude Code writes its synced skills there): `stow --no-folding -t ~ skill-explain-pull-request`.

### skill-create-junit-test Configuration
Contains a user-invoked skill for generating, refactoring, and maintaining Java unit tests following comprehensive conventions. Use when writing new tests, refactoring existing tests, or for test maintenance when the code under test has evolved (constructor changed, API updated, tests broken after refactoring):
- **`.agents/skills/create-junit-test/SKILL.md`** - the only copy of the skill. It serves Claude Code (`/create-junit-test`) and GitHub Copilot (and other `.agents`-aware harnesses). The frontmatter has only `name`, `description` and `argument-hint`. No `allowed-tools`: Claude and Copilot use different tool names and formats, so each platform asks for permissions as usual.
- **`.claude/skills/create-junit-test/SKILL.md`** - a relative symlink to the `.agents` file, because Claude Code reads only `~/.claude/skills`. Edit the `.agents` file; never replace the symlink with a copy.

The skill enforces:
- **JUnit 5 + AssertJ + Mockito** — detect availability, fall back to JUnit 4 asserts
- **Readability first:** a test reads top to bottom; stubs, the call on `subject` and assertions stay in the test method; duplication between tests is fine. Data objects are built inline with their constructor or existing builder; a helper that wraps one constructor call is an anti-pattern. A `private static a<Type>(...)` data helper is allowed only when building takes several statements and two or more tests need it. No assertion helpers, no stubs in `@BeforeEach`, no Mother/Fixtures/builder classes.
- **Data classes are never mocked:** records, Lombok DTOs, POJOs, generated models, JPA entities, value/domain objects without collaborators are real instances. No `mock(Dto.class)`, `when(dto.getX())`, `RETURNS_DEEP_STUBS`. Only collaborators are mocked; time and randomness use `Clock.fixed(...)` / `new Random(seed)`.
- **Assertions:** one `assertThat` chain per Act result, starting at the root object: `.returns(...)` per field (lambda for nested fields), at most one `.extracting(...)` as the last step, with typed factories (`list(Foo.class)`) and method references. Type narrowing only via `asInstanceOf(type(Foo.class))`, never a cast or `instanceof`. No `assertThat(result.getX())`, no `.satisfies(...)`, no computed expected values.
- **Test organization:** `when<Condition>_then<Expectation>` names, `@DisplayName` on every test method; `@Nested` only for 5+ public methods, never for a single test
- **Mocking:** `@Mock` + `@ExtendWith(MockitoExtension.class)`; no `@InjectMocks`; no `verify()` on stubbed methods (strict stubs handle that)
- **AAA structure:** Arrange / Act / Assert with blank-line separators; inputs in named `var`s; no control flow in tests
- **Parameterization:** inputs that hit the same branch go into one `@ParameterizedTest`
- **Self-check:** each rule section has a BAD → GOOD table; step 5 searches the test for every BAD pattern
- **Run loop:** step 6 runs only the generated test class, fixes and reruns (max 3 runs); it never changes an expected value to match suspected buggy code, never deletes, disables or weakens a test
- **No `mockStatic` / `mockConstruction`:** test with the real static call or `new`

**Installation note:** When stowing skill-create-junit-test, use `--no-folding` so `~/.claude/skills/` and `~/.agents/skills/` (where `npx skills` installs too) stay real directories: `stow --no-folding -t ~ skill-create-junit-test`.

### skill-interview Configuration
A keyword-triggered skill ("interview me", `/interview`; no "grill me", which belongs to Matt Pocock's `grilling` skill) that asks the user about open decisions before a task. Same one-file layout as `skill-create-junit-test`: edit `.agents/skills/interview/SKILL.md`; `.claude/skills/interview/SKILL.md` is a relative symlink to it. Frontmatter: `name`, `description`, `argument-hint` only.

**Design constraints (keep them when editing):**
- **A phase, not a product.** No output format of its own. If another skill or a template produces the result, it reads that format first (without running it) and makes sure the decisions cover its sections. After the confirm step it continues the task the user asked for and runs that other skill then. It never names other skills, so it composes with skills you do not maintain. With no follow-up task, the confirmed list is the result.
- **No topic checklist.** The model knows what a spec or an implementation needs. The skill says only: ask the decisions the result depends on, and only when the answer changes the result.
- **Question protocol:** facts from context and code, never from the user; a guess is an assumption, not a fact; rounds of questions whose prerequisites are settled; wide-impact questions alone, easy ones together (at most 4); a recommended answer (first option in a question tool, "yes" accepts it in plain text); an unanswered question is never taken as the recommendation; "don't know" becomes an open question; progress check every few rounds.
- **Question tool limits.** The body names no tool and no option count; it says "follow the tool's limits".
- **Keep it minimal.** STE English, about 25 body lines, no self-check table (it repeated the rules).

**Installation note:** `stow --no-folding -t ~ skill-interview`.

### skill-spec Configuration
A standalone skill (`/spec`, or a request to write, draft or update a spec) that writes a spec: what to build and how to check it, not how to build it. Same one-file layout as `skill-interview`: edit `.agents/skills/spec/SKILL.md`; `.claude/skills/spec/SKILL.md` is a relative symlink to it. Frontmatter: `name`, `description`, `argument-hint` only.

**Design constraints (keep them when editing):**
- **Small, independent skills.** Part of an SDD set of loosely linked skills. It never names other skills. It composes through the user's prompt (for example "interview me, then write the spec for X"): `interview` reads its format and covers the sections.
- **Lean format:** Goal, Context, Scope, Non-goals, Acceptance criteria, Assumptions, Open questions. Acceptance criteria are numbered `AC-n` in Given / When / Then.
- **No questions.** Missing decisions go to Open questions. Asking is the `interview` skill's job; if the user asked to be interviewed first, the spec skill gives way. A Scope bullet whose behavior is open gets `AC-n: blocked by open question <k>`, never an invented value.
- **No implementation design** (files, classes, steps, tasks): that belongs to a plan.
- **Update mode:** keep the source's structure (convert only on request), change only what the request changes, move answered open questions into their section, keep AC numbers stable, list the changed decisions.
- **No fixed target.** The request or the environment names where the spec goes (file, Jira, other tracker). Without a target: show it in the conversation and offer in one line to save or send it.
- **Keep it minimal.** STE English, about 30 non-empty body lines, one example AC, no self-check table.

**Installation note:** `stow --no-folding -t ~ skill-spec`.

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
- **Order by prefix:** `10-` for frameworks that set key bindings (Oh My Zsh), `50-` for tools that override them (fzf), `90-` for the prompt (Starship), which must load after every other snippet; local snippets use a numbered name too (`80-local.sh`). Snippets must be safe to load without their tool: only code that runs the tool checks for it (`command -v … || return 0`); plain `export`s need no check, because the tool can come on `PATH` later in the rc file.
- **No shell or OS checks in snippets.** Put shell-specific code in a `.bash` / `.zsh` file and OS-specific code in a `.darwin.*` / `.linux.*` file; the loader does the selection. Shared code goes in a `.sh` file with a lower prefix than its shell-specific files (for example `50-fzf.sh` and `50-fzf.darwin.sh` / `50-fzf.linux.sh`, then `51-fzf.bash` / `51-fzf.zsh`).
- **A package owns its files in `rc.d/`**, named `NN-<package>.<suffix>`; it never edits `init.sh`.

**Installation note:** `stow --no-folding -t ~ shell`. `--no-folding` is required for `shell`, `fzf`, `omz`, `starship` and `yazi`: it keeps `~/.config/shell/rc.d` a real directory, so several packages share it and untracked machine-only snippets (for example `rc.d/80-local.sh`) never land in the repo.

### omz Configuration
Contains portable Oh My Zsh plugin list:
- **`omz/.config/shell/rc.d/10-omz.zsh`** - Loaded by the `shell` loader in zsh only. If `~/.oh-my-zsh` exists (and `ZSH` is not already set), sets `ZSH`, an empty `ZSH_THEME` (the prompt is handled by Starship), and the `plugins` array, then sources `oh-my-zsh.sh`. Does nothing when Oh My Zsh is not installed. Manages all built-in and custom plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`) in one place; header comments list the clone commands for custom plugins. Loads before `51-fzf.zsh`: Oh My Zsh binds Ctrl-R, and fzf must bind it last.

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

### ltree Configuration
Contains a self-contained zsh script that mimics enough of `tree`'s behavior to serve as a drop-in for `fzf`'s Alt-C preview on machines without `tree` installed (and where installing it via Homebrew is not an option):
- **`ltree/.local/bin/ltree`** - Recursive directory walker using zsh glob qualifiers (no `find` dependency). Prints Unicode box-drawing branches (`├──`, `└──`, `│`) and a final `N directories, M files` summary line, matching `tree`'s default output shape.

Supported flags: `-C` (colorize output — directories bold blue, executables bold green, symlinks cyan, broken symlinks red), `-a` (show dotfiles), `-d` (directories only), `-L <n>` (depth limit), `--dirsfirst` (list directories before files per level). Unrecognized flags are ignored rather than erroring. Traps `SIGPIPE` so it exits cleanly when truncated by `| head -200`. This is intentionally minimal — not a full `tree` reimplementation (no `-I`/`-P` filters, no `-h`/`-s` sizes, no `--gitignore`; symlinked directories are shown but never followed).

**Installation note:** `stow -t ~ ltree` — no `--no-folding` needed. Ensure `~/.local/bin` is on `PATH` (e.g. `export PATH="$HOME/.local/bin:$PATH"` in `.zshrc`) so `ltree` can be found.

### skill-atelier Configuration
A stack-agnostic "atelier" (Opus-level code quality for fewer tokens: a strong model plans and reviews, cheaper models explore and implement) that takes any coding task and runs it through explore → decisions → plan → **checkpoint 1** → implement → verify → review → **checkpoint 2** → accept (changes stay uncommitted) or abort-discard. It knows nothing about tickets, branches, commits or PRs: other skills (for example a git-workflow skill) handle those, and the atelier works on the current worktree.
- **`.agents/skills/atelier/`** - the only copy of the skill, for Claude Code and Copilot. `.claude/skills/atelier` is a relative symlink to the folder (Claude Code reads only `~/.claude/skills`). Edit the `.agents` files; never replace the symlink with a copy.
  - **`SKILL.md`** - `/atelier <task> | resume [id]` orchestrator, which is also the planner. It runs in the main session so it can start subagents and ask the user. Frontmatter: `name`, `description`, `argument-hint`, `model: opus` (planning needs Opus; the body warns in one line if the session is not on an Opus-class model). No `allowed-tools`: the two platforms use different tool names. To avoid a permission prompt on every script call in Claude Code, add to `permissions.allow` in `~/.claude/settings.json`: `Bash(~/.claude/skills/atelier/scripts/atelier *)` and the same rule with your absolute home path (`Bash(/Users/<you>/.claude/skills/atelier/scripts/atelier *)`), `Bash(git --no-pager status *)`, `Bash(git --no-pager rev-parse *)`, `Bash(git --no-pager diff *)`, `Edit(.atelier/**)`. Model-invocable on purpose: the description limits the trigger to the keyword "atelier" or a calling skill, so other skills (for example git-workflow) can chain it.
  - **`explorer.md`**, **`implementer.md`**, **`reviewer.md`** - subagent prompts. The orchestrator starts a general-purpose subagent with "read `<skill dir>/<role>.md` and follow it" and sets the model per start: explorer `haiku` / `gpt-6-luna`, implementer `sonnet` / `claude-sonnet-5.5`, reviewer `opus` / `claude-opus-5.5` (Claude Code / Copilot). The orchestrator never reads these files, so they cost it no context.
  - **`scripts/atelier`** - bash script (macOS bash 3.2 compatible) called by the orchestrator by absolute path as `<skill dir>/scripts/atelier <subcommand> <run-id> ...` (no `PATH` setup; the skill folder is self-contained). Subcommands: `init`, `dirty`, `state`, `clock`, `start`, `log`, `run`, `validate`, `amendments`, `plan-gate`, `gates`, `changed`, `preexisting`, `snapshot`, `review-diff`, `recheck-diff`, `report`. First output line is `key=value` pairs, then max 20 finding lines. Exit 0 = pass, 1 = miss or fail, 2 = usage error, 124 = timeout.
- **`tests/atelier.test.sh`** - smoke test: builds a temp git repo with a fake run and checks the exit code and first line of each subcommand. Run it with `/bin/bash` after every script change. `.stow-local-ignore` keeps `tests/` out of the symlinks.

**Design constraints (keep them when editing):**
- **No agent files.** Custom agent files (`.claude/agents`, `.copilot/agents`) were dropped: two copies per role, different frontmatter per platform. Role prompts live in the skill folder; the model is set when the subagent starts. Former per-agent `tools` and `maxTurns` limits are prompt rules now: the reviewer never edits project files and runs no shell command that changes a file; each role file has a tool-call budget (explorer ~40, implementer ~80, reviewer ~25). Nothing enforces the budget.
- **The orchestrator plans.** A subagent cannot ask the user questions, so the planner is merged into the orchestrator. After explore it asks the open decisions itself (**Ask decisions**: rounds, at most 4 questions, recommended answer first, facts from the digest), saves them in `task.md` under `## Decisions`, then writes `plan.md` with a `## Decisions` section. It does not know the `interview` skill: that skill is started by the user only. To combine them, say "interview me, atelier: <task>": the interview asks first and then starts the atelier, which treats decisions already made in the chat as settled (the interview then reads code in the main session without a digest: more tokens, the user's choice). `amend`, `diagnose` and `revise` are orchestrator "plan steps"; they ask too when a deviation needs a user decision. The plan context stays in the session, so an amendment needs no new planner start.
- **The script owns the deterministic steps.** Exit codes, not model judgement, decide pass/fail. Caps, required headings, gate rules and the weakened-test patterns live only in the script. The skill text names the subcommand and the routing on its result. `run` takes the verify, lint and full commands from `state.md` (approved at checkpoint 1) and enforces a time limit (570 s, `ATELIER_TIMEOUT`) below the Bash tool limit. `run full` has its own limit (3600 s, `ATELIER_FULL_TIMEOUT`); it runs in the background where the platform can notify on completion (Claude Code), else with `ATELIER_FULL_TIMEOUT=570`. Amendment steps are written as `- replace|add step <k> — <path> (<kind>)` and test rows in the plan's table form because `gates` and `plan-gate` parse them.
- **The orchestrator never does subagent work.** The **Delegation** rules let it read `digest.md` and only the project files the digest (or plan, deviation, log) names, and write only `task.md`, `plan.md` and amendments. It never edits project files, never explores broadly, never reviews. Phase 0 step 0 (preflight) stops the run if no subagent tool exists. `atelier validate` checks for a new `usage.md` row before it accepts a subagent file, so a subagent file the orchestrator wrote itself is caught. Plan files (`plan.md`, `plan-amendment-*.md`) skip the row check: the orchestrator writes them. `validate` accepts them only with the label `atelier-orchestrator`, and rejects that label for subagent files. These are prompt rules; fallback if they fail: a `preToolUse` hook that denies edits outside `.atelier/`.
- **Only the explorer reads the codebase broadly.** The orchestrator opens only files named in the digest, with at most 5 targeted grep/glob calls to fill a gap. It passes paths, not contents, to subagents.
- **Handoffs are size-capped files** in `<project>/.atelier/runs/<id>/`. Caps and required headings are in the script (`validate`). Others: `task.md`, `review.diff`/`recheck.diff` (orchestrator-built, never read by it), `snap.index`, `*.log`, `state.md`, `usage.md`, `superseded/`. The orchestrator runs `atelier validate` after every subagent and after it writes a plan file. `.atelier/` goes to `.git/info/exclude`, never `.gitignore`.
- **Usage ledger.** `usage.md` has one row per subagent start (mode, outcome, model, tokens, tool uses, orchestrator-measured duration) and one row per baseline/verify+lint/full command. The orchestrator's own planning has no row. `log` and `run` write the rows; `validate` marks the row of a failed file `invalid`. Tokens are approximate. On Copilot, tokens and tool uses are `n/a`; see `/usage`.
- **No per-project config.** The explorer detects the verify command. You approve the verify command at checkpoint 1. The orchestrator runs it itself and never trusts the implementer's self-check.
- **Loops.** The implementer stops with a `DEVIATION` instead of improvising. The orchestrator answers with a delta amendment. Caps are in the skill's Loop caps table and hand control back to you. The `amendments` count comes from the files on disk, not from model memory. `state.md` is written once, then updated field by field. A repeat deviation goes straight to the deviation checkpoint. The implementer preflights all remaining steps and reports every deviation at once. `amend` fixes the whole class of a wrong assumption. User-requested work (`revise`) never counts against the caps. A baseline verify on the fresh branch keeps pre-existing failures from burning the fix budget. Files the worktree already had changed are `preexisting_dirty` and never staged. `atelier dirty` records them per file (`-uall`); an entry that ends in `/` also matches the files under it. Every implementer run sets `phase=implement`, so `resume` after a crash runs gates and verify before review or recheck. There is no general planner → explorer loop (5 targeted grep/glob calls are cheaper). The one exception is **Re-plan from scratch**: the explorer runs once in `mode: refresh` and adds `## Corrections` to the digest; the orchestrator reads it first.
- **Gates before verify** (plain git/grep, no model cost): changed paths ⊆ planned paths, planned tests exist, no test removed or skipped (`atelier gates`; a modify-step or test-table file that exists in `HEAD` may remove test lines only if it adds at least as many; a new test file is scanned whole for skip markers; a skip marker is always a miss; files under `__snapshots__/` next to a planned test file are in scope). A miss counts as a verify failure. Every AC maps to a test case. For `Type: fix` the regression test must fail before the fix.
- **Plan gate** (`atelier plan-gate`) before checkpoint 1: `modify`/`delete` paths exist, `new` paths do not, every AC is in the test table, `## Verify` has a command or `none`. A step path in `preexisting_dirty` is a warning. On a miss the orchestrator fixes `plan.md` once. It also sets `verify_cmd`, `full_cmd` and `lint_cmd` from the plan's `## Verify`. It is the cheap stand-in for a plan-reviewer; checkpoint 1 is the human plan review.
- **Lint and full suite.** `lint_cmd` runs after `verify_cmd`; a lint failure is a verify failure. `full_cmd` runs once on accept; on failure you pick fix / accept anyway.
- **Review (Phase 4.5).** The Opus reviewer runs once per run on `review.diff` and writes `review.md`. `CHANGES` gives one implementer `fix`, gates, verify, then one focused recheck (Phase 4.6) on `recheck.diff`, the diff between two temporary-index tree snapshots. Recheck `CHANGES` starts no second fix; open rows go to checkpoint 2. Review fixes never count against `amendments`; a DEVIATION during a review fix counts like any deviation.
- **Continue, don't respawn.** If a send-message tool exists (`SendMessage` in Claude Code), a `fix` right after an implementer run goes to the same agent. The preflight loads `SendMessage` with ToolSearch when it is deferred. Fresh start as a fallback (always on Copilot).
- **Background subagents.** The orchestrator waits for the completion notification before `log` and `validate`, and runs one subagent at a time.
- **Style.** Simplified technical English (STE) in all atelier files and user messages: one instruction per sentence, one word per concept, tables over prose, a procedure defined once and referred to by name. One body for both platforms: platform spots are "if <tool> exists" rules that name the Claude Code and Copilot tool (question tool, `$ARGUMENTS`/`INPUT`, SendMessage, ledger `?`/`n/a`, background run).
- **Cost rules.** The explorer updates its file in place with Edit. Caps are limits, not targets. The orchestrator reads digest line ranges only and never reads the role files. Implementers redirect build output to a log and read its tail. They read only the digest sections Tests, Idioms & conventions and Project rules. Subagent replies are one fixed-form line plus open items (≤5 lines).
- **Project and user rules.** All project and user rules (CLAUDE.md, AGENTS.md, rule and instruction files) are mandatory for the implementer and win over surrounding code. The reviewer verifies them: a must/never violation is `major`, else `minor`. The atelier does not search for rule files; the harness loads them.
- **Planner design rules.** Idioms first. A design pattern needs a justification, the rejected simpler alternative, and ≥2 concrete variants or a real extension point. These rules are independent of `rule-java`.
- **Show, then ask.** Every checkpoint writes its summary as message text before the question; the question text holds no summary. `resume` reads the input files and runs the checkpoint again.
- **Checkpoint 2 exits.** Accept / abort (discard: restore tracked, remove untracked by explicit path, never `preexisting_dirty`). Request changes is the free-text answer (AskUserQuestion allows 4 options).
- **Implement loop.** One named procedure in the orchestrator: validate `impl-report.md` → gates → verify. Every route that runs the implementer ends in it. A verify failure is counted once, where it is found (gate miss, or non-pre-existing Phase 4 failure); the failure table only routes. `validate` accepts one subagent file per subagent row (keyed by agent, not file name), so a subagent file the orchestrator wrote after a valid one is caught, also under a new name. Ledger modes have no spaces (`fix:verify`, `fix:verify:cont`, `implement:retry`).
- **Known heuristic limits (accepted):** the weakened-test gate does not see changed expected values; the skip patterns miss `xtest(`, `it.todo`, `xfail` and `assume*`; a red baseline can hide that new tests never ran; a rename checks only the new path; a planned test name found in a comment satisfies the tests gate; `preexisting` normalizes digits, so a summary line (`Tests run: N, Failures: N`) always matches the baseline and only per-test error lines decide.
- **Backlog (reviewed, deliberately not built):** per-repo facts cache (`.atelier/project.md`), size triage (S-tasks planned on a cheaper model).
- **Not in the MVP yet:** plan-reviewer (separate Opus pass over `plan.md` before checkpoint 1), size triage, commit guard hook. Commit, push and PR rely on checkpoint 2 plus platform approval prompts.

**Installation note:** `stow --no-folding -t ~ skill-atelier`. `--no-folding` keeps `~/.claude/skills` and `~/.agents/skills` as real directories; `~/.claude/skills/atelier` becomes a link to the package's folder symlink. Moving from the agent-file layout: `stow -D` cannot remove the old links once the files are gone, so remove them by hand (`find ~/.claude/agents ~/.copilot/agents -maxdepth 1 -name 'atelier-*' -type l ! -exec test -e {} \; -delete; rm -f ~/.claude/skills/atelier/SKILL.md ~/.local/bin/atelier; rmdir ~/.claude/skills/atelier`), then restow. The script is part of the skill folder; the preflight stops a run if it is missing.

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
- Shell snippets: stow into a throwaway target (`stow --no-folding -t "$tmp" shell fzf omz starship yazi`), then run `HOME="$tmp" /bin/bash --norc -ic '. ~/.config/shell/init.sh'` and `HOME="$tmp" /bin/zsh -fic '. ~/.config/shell/init.sh'`. Use interactive shells: fzf sets up nothing in a non-interactive one. Test macOS bash 3.2 too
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
- Rules and skills exist in paired Claude Code (`.claude/`) and GitHub Copilot variants (`.copilot/instructions/` for rules, `.agents/skills/` for skills) — keep both in sync when changing either. Exceptions: `skill-create-junit-test`, `skill-interview` and `skill-spec` have one file in `.agents/skills/`; their `.claude/` path is a file symlink. `skill-atelier` has one folder in `.agents/skills/`; its `.claude/skills/atelier` path is a folder symlink.
- When adding or changing a package, update `README.md` (contents, stow commands, symlink list) and this file.
- Do not commit `skill-create-junit-test/.claude/skills/synced/` — it is generated by Claude tooling.

## External Documentation References
- Vim documentation: `:help` in Vim
- IdeaVim plugins: https://jb.gg/ideavim-plugins
- IdeaVim actions: https://jb.gg/abva4t
- Starship config: https://starship.rs/config-schema.json
- Gruvbox theme: https://github.com/morhetz/gruvbox
