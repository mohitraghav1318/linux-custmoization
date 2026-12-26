# linux-customization

Backup of my Ubuntu desktop: niri, DMS (Dux Modular Shell) 2.2, and Ghostty.

| Folder | Goes to | Holds |
|---|---|---|
| `config/niri/` | `~/.config/niri/` | niri config, keybinds, displays, window rules |
| `config/dms/` | `~/.config/dms/` | DMS settings, plugin settings, plugin lock file |
| `config/ghostty/` | `~/.config/ghostty/` | Terminal config |
| `zsh/zshrc` | `~/.zshrc` | Shell config (added by the first `./backup.sh` run) |

## Update the backup

`./backup.sh` copies the current configs here. It only reads the live files,
and stops if it finds something that looks like a key or password.
Check `git diff`, then commit and push.

## Restore after a reinstall

1. Install niri, DMS, Ghostty, zsh, zsh-autosuggestions, zsh-syntax-highlighting and Powerlevel10k.
2. Run `./restore.sh`. It saves any existing files before replacing them.
3. Run `dms plugins restore config/dms/plugins.lock.json` to reinstall the plugins.
4. Log out and back in.

## Not included

- Wallpapers. The carousel plugin expects them in `~/Pictures/wallpapers`.
- Plugin code, which is reinstalled from the lock file.
- Wallpaper-generated colours, which DMS creates again.
