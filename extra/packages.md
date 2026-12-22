# Fresh Arch desktop packages

Start with a working Arch Linux installation. This checklist covers the
Umbriel desktop and the tools used by these dotfiles.

## Install first

```sh
sudo pacman -Syu --needed \
  umbriel noctalia greetd noctalia-greeter luciole xdg-desktop-portal-gtk \
  kitty fish zoxide git emacs stow chromium ripgrep fd wl-clipboard fzf \
  otf-commit-mono-nerd noto-fonts noto-fonts-emoji \
  pipewire-alsa pipewire-pulse wireplumber
```

- Fish initializes `zoxide`.
- Kitty and Noctalia use `CommitMono Nerd Font`. If you prefer the full
  [`nerd-fonts` group](https://archlinux.org/groups/x86_64/nerd-fonts/),
  use it in place of `otf-commit-mono-nerd` and include CommitMono when
  prompted. Keep `noto-fonts` and `noto-fonts-emoji` for general desktop
  text and color emoji.
- `umbriel` pulls in its screen-sharing portal from the official repos.
  The dotfiles select Luciole for Open and Save dialogs, with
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

- `bluez` and `bluez-utils`: install these and enable `bluetooth.service`
  if you use Bluetooth. Pair devices from Noctalia's Control Center.
- `pavucontrol` and `playerctl`: per-app audio routing and media controls
  from the terminal, respectively.
- `ddcutil`: brightness control for compatible external monitors. These
  Noctalia dotfiles enable DDC/CI support.
- [Autolith](https://autolith.org/#install): a separate install for Emacs
  and terminal workflows. Follow the upstream Linux instructions and
  sign in to a provider.

## Optional AUR apps

- `vesktop`: Discord client with Vencord.
- `vial-appimage` or `via-bin`: keyboard configuration, depending on the
  firmware your keyboard uses.
- `freefem`: finite-element simulations.
