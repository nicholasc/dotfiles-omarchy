# Omarchy dotfiles

This directory (`~/.config`) is the project root. Version control is a bare repo:
`git --git-dir=$HOME/Work/dotfiles --work-tree=$HOME` (alias `dots`). Stage explicit
paths only; never `add -A` or `add .` (the work tree is all of `$HOME`).

## Agent skills

### Issue tracker

GitHub Issues on `nicholasc/dotfiles-omarchy` via `gh -R`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default five-role vocabulary (needs-triage, needs-info, ready-for-agent, ready-for-human, wontfix). See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` + `docs/adr/` in `~/.config`. See `docs/agents/domain.md`.
