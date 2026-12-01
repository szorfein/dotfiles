# Changelog

## v5.42.5 - Familiar - Nov. 18 2026

- New theme
- Change Reaver by the new faster [Ryvst](https://github.com/szorfein/ryvst)
- Update slider look on EWW, more like defined by material 3.
- Config for fastfetch
- Support for the language Go

### Shell

- Support pnpm when installed (faster than npm)
- Add [Zoxide](https://github.com/ajeetdsouza/zoxide) for ZSH, work's like the
  [z](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/z) plugin
- Support for Go lang

### Otter-launcher

- Update to the last version `> 0.8`, otter-launcher use ratatui.
- Add prefix 'vol' which open wiremix

### Eww

- Better slider look

### Fixes

- Use strip_comp on ryvst/swayfx
- Yazi has changed "name" by "url" in the configuration...
- kitty run otter-launcher with -1 (run faster)
- nvim top bar (heirline, gitsigns) for themes Valyria and Vibe.
- Auto start pipewire on Voidlinux with sway/autostart.

## v5.32.2 - Valyria

### New dependencies

- Use elogind as session management instead of seatd/turnstile/etc...
- Update the 6 buttons on the last panel ("Group Apps"), can open (left click)
  and close (right click): Kew (music), Yazi,
  [Bulletty](http://bulletty.croci.dev/) (rss),
  [Glances](https://github.com/nicolargo/glances) (monitoring), Web browser
  (librewolf for now) and last [Element-desktop](https://element.io/en) (matrix
  chat).
- Add [Kew](https://codeberg.org/ravachol/kew) to replace the all the stack MPD,
  NCMPCPP and MPC, CAVA.
- Change dependency "light" with
  [brightnessctl](https://github.com/Hummer12007/brightnessctl), TODO: desktop
  need ddutils....
  [#c16633c](https://github.com/szorfein/dotfiles/commit/c16633c4013a9c5eddb4e857468191715240c8fe)
- Upgrade sound server from ALSA to Pipewire + ALSA and all scripts related, add
  [wiremix](https://github.com/tsowell/wiremix).
  [#6a6be22](https://github.com/szorfein/dotfiles/commit/6a6be22ea3d6b5cd0f9653a8fa719ae70d95f1c8)

### Otter-launcher

- List and open a project with Kitty/Tmux with [v]
- List and open any books (pdf|epub) on your computer with [b]
- Fsel is now SUPER useful and fast by using pre-generated list with
  [fd](https://github.com/sharkdp/fd) (better than 'find').
  [#0ab7b3f](https://github.com/szorfein/dotfiles/commit/0ab7b3f711dd11a26405fc429fd87da64fcaf4a3)
- Update Fsel to the version 3.0.0.
  [#0930b1e](https://github.com/szorfein/dotfiles/commit/0930b1ee5a0ebd5070cbcf15130737019a000e41)
- Make config for foot and kitty.

### Neovim

- Move Neovim configurations at [VIe](https://github.com/szorfein/vie). Should
  be used by all my dotfiles.
  [#5981707](https://github.com/szorfein/dotfiles/commit/598170781e800ee9d31d6f0db0f57de301d45400)

### Dunst

- Single dunst PID on all my dots (-r 666), this make pop all notifications on
  one line.

Hunt applications displaying non conform (ugly) notification:

- Correct Kew

### Fixes

- Remove Blur effect from SwayFX, slow down too munch my netbook's performance
  and EWW.
- Animations on the left and the right bar.
- media.sh (playerctl), robust solution to filter all the parameters.
  [#0613f7c](https://github.com/szorfein/dotfiles/commit/0613f7c031a03b54e2753fb6e71032b022ffafde)

## v5.20.0 - Vibe - Feb. 22 2026

New Purple colorscheme. Add the terminal Kitty, enhance Neovim capability and
few bugs fixes.

### New Terminal Kitty

Add configs for the terminal Kitty, user should choose between Foot or Kitty.
The both can't works together. Kitty has few advantage compared to foot:

- Reload colors when changing themes, on Foot we should kill the server which
  kill all the terminals open...
- Font symbols display better.

So install one:

    stow -D foot -t ~ && stow kitty -t ~
    stow -D kitty -t ~ && stow foot -t ~

### SwayFX

- Add a little blur effect on foot and eww dialog windows and shadows.
- The change theme dialog window use Eww scroll.
- Rewrite of the Network sidebar (the last), I work on the new 11 buttons on the
  next release...
- The playlist use mpv now instead of mpd/mpc. Add your favorite musics in
  ~/.config/eww/widgets/music.yuck (at the bottom)
- Better changetheme with Kitty

### Zsh

- Install npm package `npm -g install <package_name>` under ~/.npm.
- Finally add a Starship config.

### Neovim

- Each theme now use their own Heirline config bar.
- Better works with Astro.js/Vue.js, (eslint_d, prettier, astro-ls, tailwind,
  biome)
- Conform, Neovim-lsp: add javascript/typescript with prettier and
  typescript-language-server.
- Enable fold on Markdown files, use zc (close), zo (open).
- Load last session (per directory) with `<leader>ss` (Session Select) or
  `<leader>sl` (Session Last).
- Use mini-autopairs and disable windwp/nvim-autopairs.
- Add mfussenegger/nvim-lint, which add more linter combined with neovim-lsp.
- Start speed improved: disable some providers (node,python,perl,ruby) and
  disable the search of updates from Lazy.nvim at start. Things to run a
  `:Lazy sync` time to time.

### Fixes

- Correct on Holy: gtk-3 buttons, tmux colors.
- Correct typography display-small on all themes.
- Eww dialog windows close/open fine now.

## v5.0.0 - Abyss - Dec. 1 2025

#### Global change

- Add Gtk-3, Gtk-4 colorscheme
- Move awesome-m3 dots on separate branch
  https://github.com/szorfein/dotfiles/tree/focus-2.0.0
- Replace [NNN](https://github.com/jarun/nnn) by
  [Yazi](https://github.com/sxyazi/yazi)
- Use IosevkaTermSlab on Foot instead of IosevkaTerm
- Change terminal WezTerm by Foot

#### Sway - EWW

- New Blue/Cyan theme - Abyss
- Different colors for button-groups and icon-button
- More buttons on music player
- Convert all images used by EWW at start (help for default image cover album,
  changetheme)
- Change app launcher wmenu by
  [otter-launcher](https://github.com/kuokuo123/otter-launcher) +
  [fsel](https://github.com/Mjoyufull/fsel)
- Add lock screen with Swaylock and a custom version of
  [Swaylock-fancy](https://github.com/Big-B/swaylock-fancy/tree/main)
- EWW multi screens

#### Neovim

- More plugins with Mason, Neovim-LSP, Whichkey,
  [Zettel](https://github.com/michal-h21/vim-zettel), Trouble.
- Use
  [Snack.picker](https://github.com/folke/snacks.nvim/blob/main/docs/picker.md)
  instead of lua-fzf
- More LSP enabled with [codebook](https://github.com/blopker/codebook),
  [bashls](https://github.com/bash-lsp/bash-language-server),
  [luals](https://github.com/luals/lua-language-server),
  [rubocop](https://github.com/rubocop/rubocop).
- More Emacs shortcuts
- Remove [resession](https://github.com/stevearc/resession.nvim) and use native
  mksession with [persistence](https://github.com/folke/persistence.nvim).

#### Bugs Fix

- Use conditional winbar (Heirline) for unwanted buffer/window list.
- Use imagemagick to convert cover album image, image too big has a HUGE
  performance impact on EWW.
- Correct all eww/daemons,scripts (thanks shellcheck). Make them compatible with
  Dash (for Void Linux) when possible or specify the use of /usr/bin/env bash.
- Downgrade fsel version (1.1.0) to be able to compile on voidlinux.

## v4.0.0 - Jinx - Oct 17 2025

#### Global change

The repo contain a lot of lua files, so i include configuration for linter
[stylua.toml](https://github.com/szorfein/dotfiles/blob/main/stylua.toml) (lua)
and [.prettierrc](https://github.com/szorfein/dotfiles/blob/main/.prettierrc)
(json, markdown, yaml, css)

#### Sway - EWW

- New SwayFX theme.
- Add notification with Dunst for SwayFX.
- Rewrite the last sidebar windows (network).
- New logout screen with basic action 'poweroff', 'hibernate', 'quit Sway' and
  'lock screen'.
- New changetheme widget (dialog), can switch between Holy and Jinx.
- New set of icons widgets from
  [m3 button-groups](https://m3.material.io/components/button-groups)

#### Neovim

- Add shfmt to format shell script.
- Add [snacks.nvim](https://github.com/folke/snacks.nvim)
- Add [blink.nvim](https://github.com/Saghen/blink.nvim)
- Add [luasnip](https://github.com/L3MON4D3/LuaSnip)
- Remove [dressing.nvim](https://github.com/stevearc/dressing.nvim)
- Remove
  [indent-blankline](https://github.com/lukas-reineke/indent-blankline.nvim)

#### Bugs Fix

- tmux: remove default-terminal on Wayland, cause many bugs when (tmux-256color)
  not present and separate configs for X and Wayland.
- zsh: force the load of .zshenv (not loaded before on Gentoo...)
- zshenv: check if command exist before setting variables.
- Correct eww variable wifi-ssids
- Playerctl can works also with firefox, brave, mpd, mpv.

## Dotfiles Reorg.- Sep 28 2025

- dropped vim 8 configuration...
- dropped vifm configuration...
- move bin/ scripts into zsh/
- rename themes-m3 - awesome-m3-themes
- rename themes - awesome-m2-themes
- move older i3, subtle configs to hidden_stuff/

## Holy v3.2.0 - May 10 2025

- Add a colorscheme for Holy (terminals app)
- Add configuration for [foot](https://codeberg.org/dnkl/foot)

### Fixes

- picom glx errors on awesome startup

## Holy v3.0.0

### News

- Wayland with SwayFX (raise some old i3 themes?).
- Wrote widgets with [EWW](https://github.com/elkowar/eww).
- Add Tmux Plugins [catppuccin](https://github.com/catppuccin/tmux),
  [mode-indicator](https://github.com/MunifTanjim/tmux-mode-indicator).
- Add Neovim with LazyVim, add configs for
  [heirline](https://github.com/rebelot/heirline.nvim),
  [catppuccin.nvim](https://github.com/catppuccin/nvim),
  [fzf.lua](https://github.com/ibhagwan/fzf-lua) and many more...
- Add [Wezterm](https://wezfurlong.org/wezterm/index.html).
- Add [Reaver](https://github.com/szorfein/reaver) to downloads all stuff icons,
  fonts, wallpapers, plugins and more...
- Add `fzf` for Tmux and Neovim, see `v` aliase (zsh).
- `stow.sh` script, should make install and removal of stow links more easy.
- GTK-Theme generated with
  [oomox](https://github.com/themix-project/oomox-gtk-theme) for new themes.
- Nemo (replace vifm) and we also have `nnn` for Nerd.
- [playerctl](https://github.com/altdesktop/playerctl) MPRIS on top of mpd, mpc,
  mpv. Mitigate here since I don't use spotify or any other web service for
  music but we'll see...

### Updated

- zsh, tmux now support wayland.

### Dropped

- `install` script, replaced by reaver and yaml files.
- `vifm` configs (ueberzug no longer maintained).

## v2.0.5 - December 2024

- New Doom Emacs colorscheme (vamp)
- Update awm-m3/picom
- Update bin/ydl script to convert thumb in jpg (default convert in webp).
- Remove vifm/bin, new option to install `./install --vifm`.
- Use `kill -s USR1` instead of `kill -USR1`, compatibility POSIX shell.
- Font Iosevka and IosevkaTerm (missed) update to the v3.2.1 (was 2.1.0).

## Focus v2.0.0 - September 2024

New theme Focus, for the install, see
[here](https://github.com/szorfein/dotfiles/tree/main/awm-m3/.config/awesome).

### News

- New awesome configs based on spec of [Material 3](https://m3.material.io).
- New config are in `awm-m3`, themes comptatible are now in `themes-m3` folder.
- Add 6 themes in
  [themes-m3](https://github.com/szorfein/dotfiles/tree/main/themes-m3) - Focus
  (new), Lines, Morpho, Miami, Sci, Connected (resurrect for green tone).
- All colors has been remade to support Material 3 and their
  [Design Token](https://m3.material.io/foundations/design-tokens/overview).
- Vim (and lightline) colorschemes are pushed on
  [vamp.vim](https://github.com/szorfein/vamp.vim), based on Dracula (5000+
  lines of codes generated).
- Write a script to generate themes
  [new-theme-m3-maker.sh](https://github.com/szorfein/dotfiles/blob/main/awm-m3/bin/new-theme-m3-maker.sh),
  works with
  [material-theme-builder](https://material-foundation.github.io/material-theme-builder/).
- Add colors for Doom Emacs, you need to edit `~/.config/doom/config.el` and add
  `(setq doom-theme 'doom-shadow)` to load the theme.

### Updated

- ZSH now include [starship](https://starship.rs/) -
  [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) -
  [zsh-autosuggestion](https://github.com/zsh-users/zsh-autosuggestions) with
  ohmyzsh.
- New plugins enabled on ohmyzsh -
  [see more](https://github.com/szorfein/dotfiles/blob/main/zsh/.zshrc)
- Vim now support true colors.
- The [install script](https://github.com/szorfein/dotfiles/blob/main/install).

### Dropped

- [spaceship-prompt](https://github.com/denysdovhan/spaceship-prompt)
