# fcitx5-us-intl-quotes

US-International typing for Wayland with dead keys for Spanish accents, but with plain quotes that behave like quotes.

## What it does

| Keys | Result |
|---|---|
| `'` `a` / `'` `e` / ... | á é í ó ú |
| `"` `u` | ü |
| `~` `n` / `~` `N` | ñ Ñ |
| `'` `'` / `"` `"` | `'` / `"` |
| `'` `t`, `'` `s`, `'` `n`, ... | `'t`, `'s`, `'n` (not ´t, ś, ń) |
| `"` `h`, `"` `t`, ... | `"h`, `"t` (not ḧ, ẗ) |

So `'string'` and `"hello"` type normally, and the accents you need are still one dead key away. Works in Chromium/Electron apps (Brave, VS Code) running natively on Wayland.

## What's in here

| File | Purpose |
|---|---|
| `profile` | Fcitx5 profile with `keyboard-us-intl` as the only input method |
| `XCompose` | Base `~/.XCompose`: system table plus `''` -> `'` and `""` -> `"` |
| `gen-xcompose.py` | Generates the rules that make every other key type a plain quote followed by the key |
| `ime-flags.conf` | The two flags Chromium/Electron apps need to talk to Fcitx5 on Wayland |
| `hyprland-autostart.lua` | Starts Fcitx5 with Hyprland (Lua config, 0.55+) |

## Setup

1. Install Fcitx5 (Arch: `sudo pacman -S fcitx5`) and close it if it is running.
2. `cp XCompose ~/.XCompose && python3 gen-xcompose.py >> ~/.XCompose`
   Only vowels keep combining with `'` and `u` with `"`. Change that with `--acute` and `--diaeresis`, e.g. `python3 gen-xcompose.py --acute aeiouyAEIOUY`.
3. `mkdir -p ~/.config/fcitx5 && cp profile ~/.config/fcitx5/profile`
4. Put the flags from `ime-flags.conf` in your Chromium/Electron apps' flags files. The file name depends on the launcher, e.g. `~/.config/code-flags.conf` for Arch's `code`.
5. Start Fcitx5 (`fcitx5 -d`) or use `hyprland-autostart.lua` so it starts with the session. `fcitx5-remote -n` should print `keyboard-us-intl`.

Tested on Arch with Hyprland 0.57.2, Fcitx5 5.1.23, Brave and VS Code.
