# Fresh Arch desktop packages

Start with a working Arch Linux installation. This checklist covers the
Umbriel desktop and the tools used by these dotfiles.

## Install first

```sh
sudo pacman -Syu --needed \
  umbriel noctalia greetd noctalia-greeter luciole xdg-desktop-portal-gtk \
  kitty fish zoxide git emacs stow chromium \
  otf-commit-mono-nerd noto-fonts noto-fonts-emoji \
  pipewire-alsa pipewire-pulse wireplumber
```

- Fish initializes `zoxide`. Noctalia uses `otf-commit-mono-nerd`, and the
  Noto packages supply general desktop fonts and emoji.
- The Umbriel config selects Luciole for Open and Save dialogs and uses
  `xdg-desktop-portal-gtk` as a fallback.
- `pipewire-alsa`, `pipewire-pulse`, and `wireplumber` supply desktop audio
  for ALSA and PulseAudio clients. Install `networkmanager` if you want to
  use NetworkManager and did not set it up during the Arch install.

## Install from the AUR

Build [Yay](https://github.com/Jguer/yay#installation) as your regular user.
Review the `PKGBUILD` before running `makepkg`.

```sh
sudo pacman -S --needed base-devel
git clone https://aur.archlinux.org/yay.git
(cd yay && makepkg -si)
yay -S --needed zen-browser-bin
```

Chromium is available before the AUR step. The Umbriel `Mod+Z` binding
launches Zen Browser once it is installed.

Then [link the home config](../README.md#set-up-the-home-config) and
[configure the greeter](greetd.md).

## Recommended extras

- `wl-clipboard`: `wl-copy` and `wl-paste` for shell commands in Wayland.
- `ripgrep`, `fd`, `fzf`: fast text search, file search, and interactive
  filtering for Emacs and the terminal.
- `pavucontrol` and `playerctl`: per-app audio routing and media controls
  from the terminal, respectively.
- `ddcutil`: brightness control for compatible external monitors. These
  Noctalia dotfiles enable DDC/CI support.
- [Autolith](https://autolith.org/#install): a separate install for Emacs
  and terminal workflows. Follow the upstream Linux instructions and
  sign in to a provider.
