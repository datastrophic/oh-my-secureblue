# Third-party notices

oh-my-secureblue's own files are MIT-licensed (see `LICENSE`). It builds on, or
is inspired by, the work below. Full license texts are in `licenses/` and are
shipped in the image under `/usr/share/licenses/oh-my-secureblue/`.

## Omarchy (inspiration; MIT)

The keybinding philosophy and the "one theme switches every app" idea are
inspired by [Omarchy](https://github.com/basecamp/omarchy), released under the
MIT License, Copyright (c) David Heinemeier Hansson
(`licenses/omarchy-LICENSE`). **No Omarchy source files or theme files are
copied into this repository**; all configs and scripts here were written from
scratch. If you later vendor any Omarchy file, keep Omarchy's copyright and
license notice with it. Community themes listed on themes.omarchy.org are
licensed individually by their authors; if you vendor one, include that
theme's own `LICENSE` file next to it.

## Color palettes (data only)

| Theme | Upstream | License | Notice |
|---|---|---|---|
| Catppuccin Mocha | github.com/catppuccin/catppuccin | MIT | (c) 2021 Catppuccin (`licenses/catppuccin-LICENSE`) |
| Everforest Dark (medium) | github.com/sainnhe/everforest | MIT | (c) 2019 sainnhe (`licenses/everforest-LICENSE`) |
| Tokyo Night (night) | github.com/tokyo-night/tokyo-night-vscode-theme | MIT | (c) 2018-present Enkia (`licenses/tokyonight-enkia-LICENSE`) |
| Tokyo Night values as maintained in | github.com/folke/tokyonight.nvim | Apache-2.0 | `licenses/tokyonight-LICENSE` |
| Nord | github.com/nordtheme/nord | MIT | (c) 2016-present Sven Greb (`licenses/nord-LICENSE`) |

The hex values in `system_files/usr/share/oh-my-secureblue/themes/*/colors.conf`
were checked against the upstream sources. Nord's `muted` (`#616e88`) is the
brightened comment color from Nord's documentation.

## autotiling (GPL-3.0; fetched unmodified at build time)

The image installs [autotiling](https://github.com/nwg-piotr/autotiling)
`v1.9.4` (`autotiling/main.py`), verified by SHA-256 in `build_files/build.sh`.
It is distributed **unmodified** under its own license (GPL-3.0,
`licenses/autotiling-LICENSE`); its complete corresponding source is that same
file at the pinned upstream tag. It is a separate program run as its own
process; it does not change the license of this repository's files.

## Base image and packages

The image is derived from [secureblue](https://github.com/secureblue/secureblue)
(Fedora Atomic based). Packages installed from Fedora repositories (waybar,
mako, fuzzel, foot, btop, JetBrains Mono, etc.) keep their own licenses and are
tracked by RPM metadata inside the image.

This file is a good-faith attribution list, not legal advice.
