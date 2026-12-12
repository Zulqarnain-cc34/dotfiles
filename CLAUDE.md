# Working rules for Claude on this repo

These are standing rules for this dotfiles repo, set by the user across sessions — the record that survives if a chat is lost, since it auto-loads whenever Claude Code opens this repo.

## Git workflow

- **GitHub Flow (one branch, PR-only), not Git Flow** — `main` is the only long-lived branch, no `develop`/`release` branches.
- **Every change reaches `main` through a branch, a PR, and a squash-merge — no exceptions for small changes.** Nothing is pushed straight to `main`, however small; what varies is how changes are grouped into PRs (see the batching rule below). The repo only allows squash-merge (merge-commit and rebase-merge are disabled at the repo level) — one clean commit per PR on `main`, every time, enforced by GitHub itself.
- **Conventional Commits types**: `feat`, `fix`, `chore`, `docs`, `refactor`, `style`, `test`, `build`. One vocabulary used in three places — the branch name (`<type>/<name>`), each commit's prefix (`<type>: ...`), and the squashed subject that survives onto `main` — so it never needs a per-commit judgment call about what to call something.
- **Flow**: `git checkout -b <type>/<name>` off `main` → commit → push → open a PR → `gh pr merge --squash --delete-branch --subject "..." --body "..."` (or the `/merge-pr` skill, which does this and the sync below in one step when the user explicitly runs it). Always write the subject/body yourself — never accept GitHub's auto-concatenated default; a branch with a real multi-step story deserves a message that keeps it, not one that flattens it.
- **After every merge, immediately sync local `main`**: `git checkout main && git pull origin main`, right away, not batched for later. the repo deletes the remote branch itself on merge, and `fetch.prune` clears the stale remote-tracking ref on the next `fetch`/`pull`. The **local** branch only goes when `gh pr merge` ran with `--delete-branch`, which the `--auto` path doesn't, so delete it yourself afterwards — a squash merge leaves it looking unmerged, so check the content matches first (`git diff --quiet main <branch>`) rather than reaching for `-D` blind.
- **Never leave commits on local `main`.** If `git status` shows it ahead of `origin/main` (work committed there by mistake), move that work onto a branch (`git checkout -b <type>/<name>`), then reset with `git branch -f main origin/main`, and carry on through a PR as usual.
- **Close a superseded or abandoned PR with `gh pr close <n> --delete-branch --comment "..."`**, the comment saying what replaced it or why it was dropped. Check for leftovers now and then (`git branch -a`, `gh pr list --state all --head <branch>`): delete any branch whose PR is merged or closed, or whose commits are all already in `main` (agent/worktree branches like `claude/...` included). Look at what a branch holds before deleting it.
- **Commits within a branch should be atomic** — one logical change each, and each one should leave the repo working. If a commit message needs "and," that's the signal to split it into two.
- **Commit text after the prefix stays short, natural, human** — no em dashes, no AI-sounding language, reads like a person wrote it.
- **Never add AI attribution** — no "Generated with Claude Code", "Co-Authored-By Claude", or any other AI-related marker, in commits, PRs, code, comments, or docs.
- **A finished PR gets merged promptly, not left open.** A PR still genuinely being worked on isn't "finished" yet — staying open while real iteration happens is normal. This is about not letting a *finished* PR's scope grow while it sits idle, not a cap on how many PRs can be open, and not a shortcut around the merge-approval rule below. A flaky or unconfirmed bug fix counts as still being worked on too — code merging isn't the same claim as the bug being gone, so that PR stays open until a real recurrence actually confirms it, not just once the fix looks reasonable.
- **Default to batching; only split when there's a reason to.** A session's small tidies, a session's docs updates, a session's related fixes all land in one PR, even when the pieces touch different areas, as long as they're all small and low-risk. A pile of atomic commits inside one branch is fine — on squash-merge they become one commit on `main` anyway, and the squash body lists them. The bar for giving something its own PR is specific: (a) it's genuinely risky and you'd want to revert it alone, (b) it's a flaky or unconfirmed fix, (c) it's substantial enough that bundling would make review harder, or (d) one piece is ready now and the others aren't. Everything else: one PR. "Three unrelated chores" is a batch, not three PRs.
- **When a sibling PR merges and leaves an open branch conflicting or stale against `main`**, rebase it: `git fetch origin main` → `git rebase origin/main` → resolve conflicts keeping the correct final content → re-run `scripts/validate.sh` → `git push --force-with-lease`. Safe for a branch you opened yourself, because nothing else is building on it. **Never rebase or force-push a branch you don't own**, a contributor's fork branch included — that rewrites someone else's work, which is the risk this guards against. Ask them to rebase, or merge `main` into it instead.
- **A genuinely in-scope follow-up commit can go straight onto an already-open PR** (true continuation of what it already describes, e.g. a follow-up fix to the same bug) — update its title/description to match, and note it with a short `gh pr comment`: same short, natural voice as a commit message, a sentence or two is enough. Unrelated new work always gets its own PR instead.
- **Always link a PR the moment it's opened, and reference follow-up commits by short SHA** — a clickable `[PR #N](url)` as soon as it exists, not just mentioned at merge time, keeps a visible trail back to exactly what changed and why throughout a session.
- **Do this autonomously** — create branches, commit, push, and open the PR without asking each time; opening a PR is just the normal next step once a branch's work is done.
- **A PR of yours that changes only Markdown merges itself.** Check it with `gh pr diff <n> --name-only` first, and if every path ends in `.md`, `gh pr merge <n> --auto --squash --subject "..." --body "..."`: `validate` and `gitleaks` gate it, GitHub merges it and deletes the remote branch, and you delete the local one and sync `main`. README, `CHANGELOG.md` and this file cost nothing that way. Never arm `--auto` on a PR you didn't open, or one from a fork, whatever it touches.
- **Everything else always needs the user's explicit go-ahead, every time, not just the first** — never merge because checks passed. `validate.sh` and **gitleaks** prove there is no secret and no binary; they cannot prove a login still works, and a bad `zsh/.zshenv`, `dwm` config or `sddm.conf` costs a session rather than a page. A bare "merge" covers the PRs just named as ready in the last message; if it's unclear which PR is meant, ask.
- **`main` protection**: PR required (0 mandatory approvals, because GitHub won't let the sole maintainer approve their own PR and requiring one would deadlock every change; outside work is gated by not having write access, not by this number), passing `validate` + `gitleaks`, no force-push/deletion, enforced on admins — nobody, including the repo owner, can push straight to `main`. **Never add `CodeQL` to the required checks**: it triggers on push and schedule only, never on `pull_request`, so it would never report and every PR would block for good. "Require branches to be up to date before merging" is deliberately off: at this repo's scale, the friction of resyncing every sibling PR each time one merges outweighs the risk it guards against, which running `validate.sh` locally before each merge already covers.
- **Never bypass the commit hook** (`--no-verify`, `-n`, or unsetting `core.hooksPath`): it runs a **gitleaks** scan of the staged changes (the full `validate.sh` runs in CI on every PR), and a skipped secret scan is the expensive mistake in a dotfiles repo. If the hook itself fails or hangs for a reason unrelated to the change, stop, say so, and fix the hook in its own PR.
- **Write every PR's title and description yourself, always** — a specific, feature-oriented title; body bullets grouped by component. No "Summary" heading, no testing section. **PR descriptions follow the same voice as `CHANGELOG.md`** (bold tool names, plain language, no mechanism/internals).
- **If a change closes a GitHub issue, put `Closes #N` in the PR description, never in individual commit messages** — on squash-merge, GitHub only honors a closing keyword from the PR body; commit-level ones get discarded along with the rest of the branch's history.

## Outside contributions

The repo is public, so a pull request or an issue may arrive from someone with
no write access and no reason to follow any of this.

- **Never merge another person's PR without the user saying to**, and never arm
  `--auto` on one. Say what the change actually does and whether it holds up,
  rather than that the checks went green.
- **A PR touching `.githooks/`, `scripts/`, `setup.sh` or any `build.sh` is the
  one to read line by line before it goes anywhere near `main`.** Merging it
  means its code runs on this machine from then on without anyone choosing to:
  the pre-commit hook runs on *every* commit, and `setup.sh`
  installs. A single added line in either is enough. Treat an edit to the
  secret-scanning or validation path itself as the highest-risk change this
  repo can receive, since it is the thing meant to catch the others.
- **Read a contributor's diff before running anything from it**, and don't check
  out a fork branch and run `validate.sh` or `setup.sh` to "see if it works".
  Reading it is the check.
- **CI is set up safely — keep it that way.** `secrets.yml` and `codeql.yml`
  trigger on `push` and `pull_request` with a read-only token and no secrets.
  Never switch a workflow to `pull_request_target`, and never give one write
  permissions or secrets, on a repo a stranger can open a PR against.

## Changelog

- **A substantial change adds its changelog line in the same PR**, under that day's heading (creating it if needed), never as a later separate PR. **A changelog-only PR is always a mistake** — #122 and #128 were both one, each spending a branch, a description, a round of checks and an approval on a single line. The same goes for a README tweak: it belongs to the PR that made it necessary.
- `CHANGELOG.md`: one dated heading per day, not per commit/PR/branch. A few short, high-level bullets, no `Added/Fixed/Removed` subsections, no file paths, no "verified via X" detail — that belongs in commit messages.
- **Never use a relative-time heading** like "Today's session, in short" — write a real, specific heading from the start.
- **Genuinely** small fixes don't get their own bullet (a restored dropped alias, a one-line tweak) — only substantial things earn one. If a whole day has nothing but one small fix, skip the day entirely rather than giving it its own heading.
- **One module = one bullet, even for a big feature** — fold it into that day's existing bullet as a 2-5 word noun phrase, never explaining how/why (no mechanism, config keys, file names). One-breath test: if you can't read it in one breath, cut it. Right: "...a do-not-disturb toggle, and clickable action buttons." Wrong: "...with mouse bindings reworked so a normal click does that instead of middle-click."
- Bold every software/tool/module name (`**dunst**`, `**polybar**`, `**Neovim**`, `**README**`). Don't bold generic nouns ("setup script", "idle timeout" stay unbolded).
- **Heading = the day's 1-2 biggest topics only**, short noun phrases, comma-separated — not every bullet, not chronological; smaller ones are fine left out since the bullets cover them. Keep phrases tight (shorter wins; drop filler like "overhaul"/"hardening"). Right: "fastfetch theme, newsboat audit" (from a 4-bullet day). Wrong: cramming in all 4, or padding with words that add nothing.

## Repository conventions

- Never commit compiled binaries — `scripts/validate.sh` hard-fails the build if it finds one. Build tools from source during `setup.sh` (follow `csakura/build.sh`'s pattern).
- csakura's patched source carries a matching `.patch` file (`csakura/csakura.src/*.patch`) documenting the upstream diff — historical only, not applied at build. When `csakura/csakura.src/src/csakura.c` changes, regenerate it via `git diff <pre-feature-commit>^ -- csakura/csakura.src/src/csakura.c`.
- Gitignore anything that could plausibly hold secrets, even untracked/unlinked (e.g. `gh/hosts.yml`).
- Prepend `bash_scripts/` onto `PATH` in `zsh/.zshenv` + `.profile`, never append — csakura's `-k` safety depends on this build winning over anything else named the same. Don't trust `echo $PATH` here (polluted inherited entries); verify with `env -i HOME="$HOME" TERM=xterm zsh -c '...'`.
- Dotfiles should only contain dotfiles — never vendor large third-party theme/asset bundles (SDDM themes, GTK themes, wallpapers) into this repo, even forked ones. Those live in a separate local-only `local/` directory next to this repo. Only the small selector config that picks one (e.g. `sddm/sddm.conf`'s `Current=`) belongs here, same split already used for Kvantum in `.gitignore`.

## Code quality

- No redundant or obvious comments — code should read as self-documenting. A comment earns its place only when it explains a non-obvious *why* (a workaround, a hidden constraint), not what the code already says.
- No TODO comments without a tracked issue reference.
- No debug output, commented-out code, or dead code left in a commit.
- Follow the existing patterns in whatever file or script is being touched, rather than introducing a new style alongside it.
- Prefer explicit, readable code over a clever one-liner.
- Don't over-engineer — no abstraction, flag, or config knob for a hypothetical future need.
- **Never add a systemd service/unit to make something run.** Use the target program's own hook/plugin mechanism first (a udev rule, a shell hook, the app's own config). If it genuinely has none, say so and ask before reaching for a process supervisor.

## Workflow

- Read the relevant file(s) before proposing or making a change — don't work from memory or assumption.
- Plan a complex or architectural change before touching anything — think it through, don't start editing mid-thought.
- Verify every change — run `scripts/validate.sh` (and shellcheck on any touched script) before considering it done.
- Stop and ask when a requirement is genuinely unclear, rather than guessing and building the wrong thing.

## Verification discipline

- Don't assert behavior from a label, comment, or assumption alone — trace the real mechanism or test it, every time.
- For a fast-moving tool's config/API, pin to the exact installed version's git tag, never `main`/`master`. Live-test regardless of what the docs say.
- Never use X11 window-screenshot capture here — it's repeatedly grabbed the wrong window. Use `tmux capture-pane -p` or direct command/process-state checks; ask the user to look themselves if pixel-level confirmation is truly needed.
- Close GUI test processes right after confirming. Check `pgrep` before killing by name/pattern, to protect the user's real session.
- Test through the real invocation path, not an isolated/simulated one — a fix can look clean under a synthetic test but leak through the real trigger (a different parent process, different cleanup hooks).
- Test burst-driven behavior with a realistic burst, not a single event.
