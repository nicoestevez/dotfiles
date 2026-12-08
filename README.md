# dotfiles

My configuration files, managed with [GNU Stow](https://www.gnu.org/software/stow/).

Each folder is a stow "package" whose internal structure mirrors `$HOME`. Running `stow <package>` from `~/.dotfiles` creates the symlinks in the right place.

## Contents

| Package | Files | Description |
|---------|-------|-------------|
| `zsh/` | `.zshrc`, `.p10k.zsh` | Zsh with Oh My Zsh + Powerlevel10k theme |
| `git/` | `.gitconfig` | Git configuration (identity lives in `~/.gitconfig.local`) |
| `tmux/` | `.tmux.conf` | Tmux with vi mode, mouse support and session persistence (TPM) |
| `nvim/` | `.config/nvim/` | Neovim with lazy.nvim, LSP (mason), Telescope, Treesitter |
| `vscode/` | `.config/Code/User/settings.json` | VS Code user settings (extensions listed in `vscode/extensions.txt`) |
| `kitty/` | `.config/kitty/kitty.conf` | Kitty as the outer terminal for herdr (FiraCode Nerd Font, graphics protocol, hidden tab bar) |
| `herdr/` | `.config/herdr/config.toml` | [herdr](https://herdr.dev) terminal multiplexer (catppuccin theme, `ctrl+s` prefix, vim-style pane navigation) |
| `codex/` | `.codex/AGENTS.md`, `.codex/config.toml` | Global Codex instructions and shared settings |

## Requirements

**Base:**

- `git`, `stow`, `zsh`
- [Oh My Zsh](https://ohmyz.sh/)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k) (Oh My Zsh theme)
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) and [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) (custom Oh My Zsh plugins)
- A [Nerd Font](https://www.nerdfonts.com/) for the prompt icons

**Tmux:**

- `tmux` + [TPM](https://github.com/tmux-plugins/tpm)
- `wl-clipboard` for clipboard copy (Wayland only; on macOS/X11 adjust `copy-pipe-and-cancel` in `.tmux.conf`)

**Neovim:**

- Neovim ≥ 0.10
- `ripgrep` (for `Telescope live_grep`)
- [`lazygit`](https://github.com/jesseduffield/lazygit) (for the `<leader>gg` / `<leader>gl` / `<leader>gf` keymaps via snacks.nvim). Both are system packages: `pacman -S ripgrep lazygit`, `brew install ripgrep lazygit`, or `mise use -g ripgrep lazygit` without sudo; `install.sh` warns if they are missing
- `tree-sitter-cli` and a C compiler (nvim-treesitter compiles its parsers locally; `install.sh` warns if they are missing)
- Plugins and LSP servers install themselves on first launch (lazy.nvim + mason)

**Kitty + herdr:**

- `kitty` from the system package manager (e.g. `pacman -S kitty`) plus the *FiraCode Nerd Font Mono* font, which `kitty.conf` references by name
- [herdr](https://herdr.dev): `install.sh` installs it with `curl -fsSL https://herdr.dev/install.sh | sh` if it is not on the `PATH`; update later with `herdr update`

**VS Code:**

- `code` on the `PATH` (the `install.sh` step is skipped if absent)
- Extensions are reinstalled from `vscode/extensions.txt`, refresh it with `code --list-extensions > vscode/extensions.txt`

**Optional** (the `.zshrc` detects these and skips them if absent): nvm, bun, mise, Google Cloud SDK, CUDA.

## Installation

```bash
git clone git@github.com:nicoestevez/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

The script is idempotent: it checks the base programs, installs Oh My Zsh / Powerlevel10k / zsh plugins / TPM / herdr if missing, runs `stow`, and prompts for your git identity if `~/.gitconfig.local` doesn't exist.

> If a real file (not a symlink) already exists in `$HOME`, stow will fail with a conflict warning. Back up/remove the original file and re-run the script.

After installing:

1. **Tmux plugins** — inside tmux, press `prefix + I`
2. **Neovim** — open `nvim`; lazy.nvim and mason download everything on first launch
3. **VS Code** — the script installs the extensions from `vscode/extensions.txt` (needs `code` on the `PATH`)
4. **herdr** — open kitty and run `herdr`; its config is already linked at `~/.config/herdr/config.toml`

<details>
<summary>Manual installation (without the script)</summary>

```bash
cd ~/.dotfiles
stow zsh git tmux nvim vscode kitty herdr
```

And create `~/.gitconfig.local`:

```ini
[user]
	email = you@email.com
	name = yourname
```

</details>

## Machine-specific configuration

To set up Codex on another machine, copy `codex/.codex/config.toml` into its Codex configuration directory (`CODEX_HOME` or `~/.codex`). Review any existing configuration before replacing it. Use a regular file because Codex can write machine-specific settings to it.

Put machine-specific CLI settings in `local.config.toml` in the same directory. When that file exists, `.zshrc` adds the `codex --profile local` alias. Keep this profile out of the repository.

Anything specific to a single machine (private aliases, secrets, unusual paths) **does not belong in this repo**:

- `~/.zshrc.local` — sourced at the end of `.zshrc` if it exists
- `~/.gitconfig.local` — included from `.gitconfig` (user identity)

## Adding a new package

```bash
mkdir -p ~/.dotfiles/<package>/<path relative to $HOME>
mv ~/<file> ~/.dotfiles/<package>/<path relative to $HOME>/
cd ~/.dotfiles && stow <package>
```
