# Omarchy dotfiles

Sessions start in `~/.config`, but the repo spans `$HOME`: it tracks `~/.config` plus a
few `~/.local` paths (`bin/` scripts, `share/applications/` desktop entries). These
instructions stay in `~/.config` so they don't load in unrelated projects under `$HOME`.

Version control is a bare repo:
`git --git-dir=$HOME/Work/dotfiles --work-tree=$HOME` (alias `dots`). Repo paths are
relative to `$HOME` (e.g. `.config/hypr/bindings.lua`, `.local/bin/slack-theme`). Stage
explicit paths only; never `add -A` or `add .` (the work tree is all of `$HOME`).

## Commits

- Commit messages are a single line in Conventional Commits form, e.g. `feat(hypr): add Wispr Flow window rules`. No body.
- Never add agent attribution: no `Co-Authored-By` trailer and no "Generated with" line in commits or PRs.

## Agent skills

### Issue tracker

GitHub Issues on `nicholasc/dotfiles-omarchy` via `gh -R`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default five-role vocabulary (needs-triage, needs-info, ready-for-agent, ready-for-human, wontfix). See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` + `docs/adr/` in `~/.config`. See `docs/agents/domain.md`.
