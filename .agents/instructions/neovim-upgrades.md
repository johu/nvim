# Neovim Release Upgrades

Follow this workflow for every new major Neovim release (0.N → 0.N+1).
Each upgrade lives on its own branch, `chore/nvim-0.N`, and is merged into
`main` only after the release is verified.

## 1. Start the branch

Branch from an up-to-date `main` as soon as the previous upgrade is merged.
The first two commits are always:

1. `chore(config): track neovim nightly for 0.N`: set `neovim = "nightly"`
   in `mise.toml` and change the README requirements line to "installs
   Neovim nightly and pinned StyLua".
2. `chore(health): require Neovim 0.N`: bump the minimum version in
   `lua/config/health.lua`.

Push the branch so the work is visible.

## 2. Track upstream while it is nightly

Re-check upstream periodically and again before the first beta:

- `runtime/doc/news.txt` and `runtime/doc/deprecated.txt` on `master`
  (raw.githubusercontent.com/neovim/neovim/master/runtime/doc/). Early in the
  cycle most entries are `todo` placeholders; the "removed" section and the
  commit log (`refactor!:`, `feat!:`) are the reliable signal.
- Grep `lua/`, `lsp/`, `init.lua` and `tests/` for every removed or
  deprecated API and for replaced option names.
- Run `mise run smoke` and `mise run plugins` on the nightly build and check
  `:messages` after startup for deprecation warnings.

Adopt native replacements one topic per commit (`refactor(<scope>): ...`),
and prefer removing code that a new native feature makes redundant.

## 3. Pin the release

When the stable release ships:

1. Run `mise install neovim@0.N.0` and use that binary for all checks.
2. Pin the toolchain: rewrite the first commit as
   `chore(config): bump neovim to 0.N.0` with `neovim = "0.N.0"`, and restore
   the README line to "installs pinned Neovim and StyLua versions". Reword
   the health commit body from "nightly" to "pinned toolchain".
3. Read the released `news.txt` and `deprecated.txt` in full (breaking
   changes, new features, changed features, removals, deprecations) and check
   each against the config. Do not rely on the nightly review.
4. Review every commit on the branch against the final release, not only the
   branch tip: check out each commit in a temporary worktree and run both
   test tasks. Tests for a feature may legitimately fail on commits before
   the one that introduces it.
5. Verify documentation claims against the release docs (`:help`), not
   memory. Examples from 0.13: the keys of the `multicursor` table, `dir`
   versus `mini.files` handling of directories, `:packdel` semantics.
6. Look for missed adoptions as well as breakages: renamed keys (for example
   `buffer` → `buf` in autocmd APIs), newly redundant options (defaults that
   are now on), and native commands that replace user commands.

Fix findings in the commit they belong to (interactive rebase with `edit`),
because the branch is unmerged. Add a new commit only for changes that have no
natural home. Re-run the tests and the wrap check after the rewrite.

## 4. Verify before merging

- `mise run smoke` and `mise run plugins` pass on the release binary.
- `:checkhealth config` reports no errors.
- Subjects are ≤ 50 characters and body lines ≤ 72 (see contributing.md).
- The system Neovim package is updated to the release and builds. For the
  Gentoo overlay, copy the ebuild from the Gentoo tree or the open PR, copy
  every `files/` entry the ebuild references (for example `sysinit.vim`),
  regenerate the `Manifest`, and check new dependencies such as bundled
  Tree-sitter parsers.

## 5. Merge and continue

- Rewriting a pushed branch needs `git push --force-with-lease`; confirm with
  the user first.
- Merge into `main` with `git merge --ff-only`; history is linear, with no
  merge commits. Push `main`.
- Create `chore/nvim-0.N+1` from `main` and start again at step 1.
- Update `AGENTS.md` and `README.md` if requirements or workflow changed.
