# Base-Dots

Personal dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level directory is a stow package whose contents mirror `$HOME`-relative paths (e.g. `tmux/.config/tmux/tmux.conf` → `~/.config/tmux/tmux.conf`).

## Deployment

```sh
git clone https://github.com/Cedronc/Base-Dots.git ~/Base-Dots
cd ~/Base-Dots
stow -t ~ .          # deploy every package
# or deploy individual packages:
stow -t ~ tmux
```

## tmux plugins (TPM)

The tmux config uses [TPM](https://github.com/tmux-plugins/tpm) to manage tmux-resurrect and tmux-continuum. On a fresh install, bootstrap TPM first:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
```

Then start tmux and press `prefix + I` to install the declared plugins.

<!-- test marker: verifying paths-ignore skips heavy workflows on docs-only PRs -->
