# Dotfiles

My Arch Linux desktop runs Umbriel, Noctalia, Kitty, and Fish. The `home/` directory contains one GNU Stow package for each of those apps, plus `wallpapers` for `~/Pictures/Backgrounds`.

## Set up the home config

Install GNU Stow and the apps above. Fish uses `zoxide`.

```sh
mkdir -p "$HOME/.config" "$HOME/Pictures"
./bin/stow-home         # preview
./bin/stow-home --apply # create the links
```

Back up or merge any existing config that Stow reports as a conflict, then run the preview again. The script works from any directory; in Emacs you can run it by absolute path with `M-x compile`.

The Noctalia config uses absolute wallpaper paths under `/home/isac/Pictures/Backgrounds`. Adjust those paths if your home directory differs. Review the monitor names and layout in the Umbriel and Noctalia configs on a different machine.

## Set up separately

- Emacs: use the `emacs-config` checkout and point `~/.emacs.d` at its `.emacs.d` directory.
- Luciole and Zen Browser: install separately; there is no Stow package for either.
- Noctalia Greeter: see [greetd setup](extra/greetd.md).

Previous desktop setups and configs are available in Git history.
