# Dotfiles

Managed with [GNU Stow](https://dev.to/writingcode/how-i-manage-my-dotfiles-using-gnu-stow-4l59):
each top-level folder is a "package" whose contents get symlinked into a target directory.

Run from the repo root. `-d .` is the dotfiles dir, `-t` is where the links go, and the last
argument is the package name.

## Setup

```sh
./osx/setup.sh   # macOS: Homebrew, fish, dev tools, casks
```

## Linking

```sh
stow -v -R -d . -t ~/.config/fish   fish
stow -v -R -d . -t ~/.config/nvim   lazy-neovim
stow -v -R -d . -t ~/.config/zellij zellij
stow -v -R -d . -t ~/.config/jj     jj
stow -v -R -d . -t ~/.config        starship # starship.toml
stow -v -R -d . -t ~                git      # .gitconfig + .git.d
stow -v -R -d . -t ~                ideavim  # .ideavimrc
```

`firefox/chrome/userChrome.css` goes in your Firefox profile's `chrome/` folder (see the
comments in the file).

## Notes

- `neovim/` is the old packer-based config; `lazy-neovim/` is the live one.
- Fish plugins are managed by [fisher](https://github.com/jorgebucaran/fisher) via
  `fish/fish_plugins`. Fisher-generated files (`completions/`, `conf.d/`, `functions/`) are
  git-ignored. After linking `fish`, install fisher and the plugins once (in fish):
  `curl -sL --create-dirs -o ~/.config/fish/functions/fisher.fish https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish && fisher update`
- Work-only aliases live in `fish/aliases.gong.fish` (optional, sourced if present).
- Never commit tokens. Use `gh auth` or `HOMEBREW_GITHUB_API_TOKEN` for private taps.
