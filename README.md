# Claude Code + Terminal dotfiles

Dustin's terminal setup, packaged for one-command install. Companion to the **[Claude Code in Terminal](https://github.com/shopify-playground/se-assistant/tree/main/team-presentations/claude-code-terminal)** talk (April 2026, B2B SE team).

## What's in it

| File | What it does |
|---|---|
| `ghostty/config` | Ghostty terminal emulator — TokyoNight Night, JetBrains Mono Nerd Font, background blur, macOS-native keybinds |
| `zshrc` | zsh config — Oh My Zsh + Starship prompt + modern tools (zoxide, fzf, eza, bat) |
| `starship.toml` | Two-line prompt with git state, command duration, language versions |
| `Brewfile` | All the tools: ghostty, starship, zoxide, fzf, eza, bat, ripgrep, fd, lazygit, delta, atuin, btop, tmux, jq |
| `install.sh` | Installer — backs up existing configs, brew-bundles tools, symlinks everything, configures delta as git pager |

## Install (one command)

```bash
git clone https://github.com/dustinfloer/claude-code-dotfiles ~/.dotfiles
cd ~/.dotfiles && ./install.sh
```

That's it. The installer is safe to re-run — existing configs are backed up to `~/.dotfiles-backup-<timestamp>/` before anything is touched. To revert, `mv ~/.dotfiles-backup-*/* ~/`.

## Or, let Claude do it

Inside any Claude Code session:

```
> pull my dotfiles from github.com/dustinfloer/claude-code-dotfiles
  and run the installer. back up my current configs first.
```

Claude will read the README, clone the repo, and run `install.sh` for you.

## What you get

- Terminal emulator with a theme that doesn't assault your eyes
- Two-line prompt showing where you are, what branch, what's dirty, how long the last command took
- `z <partial>` instead of `cd ~/long/path/...`
- `ctrl+r` fuzzy history, `ctrl+t` fuzzy file picker
- `ls` with icons and inline git status
- `cat` with syntax highlighting
- `lazygit` — full-screen git UI
- `delta` — beautiful git diffs
- `atuin` — shell history that syncs across machines
- `tmux` — split your terminal into panes, sessions persist across restarts

## Personal overrides

Put machine-specific stuff (tokens, paths, one-off aliases) in `~/.zshrc.local`. The installer creates an empty one for you; it's auto-sourced by `~/.zshrc` and gitignored so secrets never leave your machine.

```bash
# ~/.zshrc.local
export SOME_TOKEN="..."
alias work='cd ~/Documents/SE-Assistant'
```

## Updating

```bash
cd ~/.dotfiles
git pull
./install.sh   # re-runs brew bundle + re-links (safe)
```

## Removing

```bash
# Restore your pre-install configs
mv ~/.dotfiles-backup-<timestamp>/* ~/
rm -rf ~/.dotfiles
```

## Questions?

- Slack: `#b2b-se-team` (Shopify internal)
- Office hours: Tuesdays 11am CT — grab time on my calendar

## License

MIT. Fork it, tweak it, make it yours.
