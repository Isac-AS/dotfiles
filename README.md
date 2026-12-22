# Dotfiles

My Arch Linux desktop runs Umbriel, Noctalia, Kitty, and Fish. The `home/` directory contains one GNU Stow package for each of those apps, plus `wallpapers` for `~/Pictures/Backgrounds`.

## Screenshots

![Umbriel desktop with the floating Noctalia bar, weather, and calendar](desktop-1.png)

![Umbriel desktop with Emacs open over the wallpaper](desktop-2.png)

## Set up the home config

Install the [Arch desktop packages](extra/packages.md) before linking the dotfiles.

```sh
mkdir -p "$HOME/.config" "$HOME/Pictures"
./bin/stow-home         # preview
./bin/stow-home --apply # create the links
```

Back up or merge any existing config that Stow reports as a conflict, then run the preview again. The script works from any directory; in Emacs you can run it by absolute path with `M-x compile`.

The Noctalia config uses absolute wallpaper paths under `/home/isac/Pictures/Backgrounds`. Adjust those paths if your home directory differs. Review the monitor names and layout in the Noctalia config on a different machine.

The Noctalia bar is defined in `home/noctalia/.config/noctalia/custom.toml`. If you already customized the bar in Noctalia Settings, review the corresponding overrides in `~/.local/state/noctalia/settings.toml`; that file takes precedence. Run `noctalia msg config-reload` to reload after editing.

### Umbriel monitors

Umbriel uses its default output setup if `~/.config/umbriel/monitors.local.toml` is absent. After running Stow, use `umbriel outputs` in the session to find the connectors and modes, then add any machine-specific `[output.*]` tables to that local file. Run `umbriel config validate` to check your edits. Git ignores the local monitor file when the config directory is linked into this checkout.

The shared keybindings in `config.toml` still have shortcuts that target `HDMI-A-1`, `DP-3`, and `DP-1`. Review those bindings if the other machine uses different connectors.

## Set up separately

- Emacs: use the `emacs-config` checkout and point `~/.emacs.d` at its `.emacs.d` directory.
- Luciole and Zen Browser: install separately. The `umbriel` Stow package selects Luciole for portal-based Open and Save dialogs, with GTK as the fallback. After changing the picker, run `systemctl --user restart xdg-desktop-portal.service` and reopen the browser.
- Noctalia Greeter: see [greetd setup](extra/greetd.md).

Previous desktop setups and configs are available in Git history.
