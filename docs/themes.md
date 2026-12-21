# Themes

Colour themes live as plain data in `modules/_lib/themes/`, outside
`import-tree`. Each theme is copied from its upstream source, not adapted.
Load one by name:

```nix
(import ../../_lib/themes).gruvbox-dark-hard
```

The relative path depends on the importing file. Apps read the theme chosen
by `theme.name`; see [Choosing a theme](#choosing-a-theme).

## Available themes

| Family | Names | Source |
| --- | --- | --- |
| Gruvbox | `gruvbox-{dark,light}-{hard,medium,soft}` | [morhetz/gruvbox] |
| Gruvbox Material | `gruvbox-material-{dark,light}-{hard,medium,soft}` | [sainnhe/gruvbox-material] |
| Gruvbox Material, `mix` | `gruvbox-material-mix-{dark,light}-{hard,medium,soft}` | [sainnhe/gruvbox-material] |
| Gruvbox Material, `original` | `gruvbox-material-original-{dark,light}-{hard,medium,soft}` | [sainnhe/gruvbox-material] |
| Catppuccin | `catppuccin-{latte,frappe,macchiato,mocha}` (latte is light) | [catppuccin/palette] |
| Tokyo Night | `tokyonight-{night,storm,moon,day}` (day is light) | [folke/tokyonight.nvim] |

Aliases name the upstream defaults:

| Alias | Theme |
| --- | --- |
| `gruvbox-dark` | `gruvbox-dark-medium` |
| `gruvbox-light` | `gruvbox-light-medium` |
| `gruvbox-material-dark` | `gruvbox-material-dark-medium` |
| `gruvbox-material-light` | `gruvbox-material-light-medium` |

Gruvbox Material's default palette `material` carries no palette word.

## Apps

How each app follows `theme.name`. "Terminal colours" means the app uses the
16 ANSI colours, which WezTerm takes from the theme; nothing is generated.

| App | How | Where |
| --- | --- | --- |
| WezTerm | Colour scheme and status bar accents (`accent`, `accent2`) | `apps/wezterm.nix` |
| Neovim | Upstream plugin per family, set from `family` and `variant` | `apps/neovim.nix`, `lazyvim/plugins/colorscheme.lua` |
| bat, delta | Upstream `.tmTheme` (Catppuccin, Tokyo Night) or generated (Gruvbox) | `apps/bat.nix`, `apps/git.nix` |
| Starship | Palette from `colors` and `muted` | `apps/starship.nix` |
| SPC | TUI colours from `colors` | `apps/spc.nix` |
| Claude Code | Generated custom theme | `apps/claude-code.nix` |
| fzf, fzf-tab | `FZF_DEFAULT_OPTS` colours from `colors` | `apps/fzf.nix`, `apps/zsh.nix` |
| glow, gh | Generated glamour style, `GLAMOUR_STYLE` | `apps/glow.nix` |
| man | bat's man syntax (`MANPAGER`) | `core/environment.nix` |
| less | Bold text in `accent` (`LESS_TERMCAP_md`) | `apps/zsh.nix` |
| zsh highlighting | Terminal colours; comments in `gray` | `apps/zsh.nix` |
| mpv | Highlights in `accent`; text and backgrounds stay white and black | `apps/mpv.nix` |
| eza, zsh completion | Terminal colours (eza theme, `LS_COLORS`) | `apps/eza.nix`, `core/environment.nix` |
| devenv | Terminal colours (status line preset `terminal`) | `apps/devenv.nix` |
| Copilot CLI | Terminal colours (theme `default`) | `apps/github-copilot-cli.nix` |
| ripgrep, jq, procs, dust, fastfetch, httpie | Terminal colours (defaults) | — |

Not themed:

- Raycast and Alfred: custom themes need Raycast Pro or the Alfred Powerpack.
- Helium: the Chromium policy `BrowserThemeColor`, written with `defaults`,
  is only *recommended* (mandatory needs an MDM profile). Helium's own theme
  choice, grey by default, overrides it, so its colour is set by hand.
- The other casks have no themes of their own.

## Structure of a theme

| Key | Content |
| --- | --- |
| `name` | Theme name, as listed above |
| `family` | `gruvbox`, `gruvbox-material`, `catppuccin` or `tokyonight` |
| `appearance` | `dark` or `light` |
| `variant` | Family-specific upstream settings; see [Variants](#variants) |
| `source` | Upstream repository |
| `palette` | Upstream colour names and values, family-specific |
| `ansi` | Terminal colours 0–15, as upstream maps them |
| `muted` | Darker, calmer accents (red … aqua, orange); see [Muted colours](#muted-colours) |
| `colors` | Common keys every theme provides; apps read these |
| `tmtheme` | Optional: upstream bat theme as `pkgs.fetchurl` arguments |

Colours are hex strings without `#`, e.g. `"1d2021"`.

`colors` keys: `bg`, `bg1` … `bg4` (darkest to lightest in dark themes), `fg0`,
`fg`, `fg2`, `fg3`, `fg_dim` (strongest to weakest text), `gray`, `red`,
`green`, `yellow`, `blue`, `purple`, `aqua`, `orange`, `selection_bg`,
`accent`, `accent2` (the family's signature colours for status bars and tabs:
Gruvbox muted yellow and orange, Gruvbox Material yellow and orange,
Catppuccin mauve and blue, Tokyo Night blue and magenta).

Gruvbox Material has fewer text shades: `fg0` is its `fg1`, `fg` and `fg2` are
its `fg0`, `bg4` is its `grey0`; `fg3` is derived halfway between `fg` and
`fg_dim`, as in Gruvbox.

Catppuccin maps after its style guide: `bg` … `bg3` are `base`, `surface0` …
`surface2`, `bg4` is `overlay0`; `fg0` and `fg` are `text`, `fg2` and `fg3` are
`subtext1` and `subtext0`; `fg_dim` is `overlay1` (subtle), `gray` is
`overlay2` (comments); `purple`, `aqua`, `orange` are `mauve`, `teal`, `peach`.
`selection_bg` is `overlay2` at 25 % over `base`, made opaque.

Tokyo Night: `bg` … `bg4` are `bg`, `bg_highlight`, `fg_gutter`,
`terminal_black`, `dark3`; `fg0` and `fg` are `fg`, `fg2` is `fg_dark`, `fg3`
is derived halfway between `fg_dark` and `dark5`, `fg_dim` is `dark5`; `gray`
is `comment`; `purple` and `aqua` are `magenta` and `cyan` (the ANSI colours);
`selection_bg` is `bg_visual`.

`modules/_lib/themes/default.nix` checks every theme for these keys, hex values
and 16 `ansi` entries; a broken theme fails evaluation.

## Variants

`variant` keeps each family's own names, so apps can pass them on to the
upstream plugin (e.g. Neovim):

| Family | `variant` | Values |
| --- | --- | --- |
| `gruvbox` | `contrast` | `hard`, `medium`, `soft` |
| `gruvbox-material` | `foreground`, `background` | `material`, `mix`, `original`; `hard`, `medium`, `soft` |
| `catppuccin` | `flavor` | `latte`, `frappe`, `macchiato`, `mocha` |
| `tokyonight` | `style` | `night`, `storm`, `moon`, `day` |

## Files

- `gruvbox.nix`: the `s:gb` table and the dark/light and contrast rules of
  `colors/gruvbox.vim`.
- `gruvbox-material.nix`: the tables of `gruvbox_material#get_palette` and the
  terminal mapping of `colors/gruvbox-material.vim`.
- `catppuccin.nix`: the colours and terminal colours of `palette.json`.
- `tokyonight.nix`: the resolved `colors` table of the generated
  `extras/lua/tokyonight_<style>.lua`, terminal colours included.
- `hex.nix`: hex helpers (`mid`, `blend`) for derived colours.
- `default.nix`: collects every family's themes and aliases, validates them.
  Each family file returns `{ themes = [ … ]; aliases = { … }; }`.
- `tmtheme-rules.nix`: the 126 rules of bat's built-in `gruvbox-dark`
  ([gruvbox-tmTheme], MIT), with each colour replaced by its theme key.
- `claude-code.nix`: turns a theme into a Claude Code custom theme (JSON).
  Token roles follow [mkutlak/claude-code-catppuccin]; diff tokens are tinted
  backgrounds.
- `glamour.nix`: turns a theme into a glamour style (JSON) for glow and gh.
  Layout is glamour's built-in `dark.json`; code blocks come out in the
  nearest 256-colour match, as glamour renders them that way.
- `tmtheme.nix`: turns the rules and a theme into a `.tmTheme` file (TextMate
  format). bat uses it for every theme without an upstream `tmtheme`
  (Gruvbox, Gruvbox Material); delta reuses bat's theme. Catppuccin and Tokyo
  Night use their own bat themes ([catppuccin/bat], tokyonight's
  `extras/sublime`). Only one rule
  differs from the original: the PlainTasks header background, which has no
  palette colour.

[gruvbox-tmTheme]: https://github.com/subnut/gruvbox-tmTheme

## Muted colours

Gruvbox's neutral accents lie exactly halfway between its dark and light
accents, e.g. red `fb4934` and `9d0006` give `cc241d`. Gruvbox Material has no
such set; its `muted` equals its normal accents. Catppuccin and Tokyo Night
derive one by Gruvbox's rule, between `mocha` and `latte` and between `night`
and `day`; each the same for all its variants. This is not upstream data.

| Colour | Catppuccin | Tokyo Night |
| --- | --- | --- |
| red | `e24d70` | `f65079` |
| green | `73c166` | `7ba151` |
| yellow | `ecb866` | `b68d53` |
| blue | `538df7` | `548ff0` |
| purple | `a96ff3` (mauve) | `a977f4` (magenta) |
| aqua | `55bab7` (teal) | `3ea0cb` (cyan) |
| orange | `fc8b49` (peach) | `d87d32` |

## Gruvbox versus Gruvbox Material `original`

Gruvbox Material's `original` palette does not replace Gruvbox:

| Aspect | Gruvbox | Gruvbox Material `original` |
| --- | --- | --- |
| Accents (red … orange) | bright (dark) / faded (light) | same values |
| Foreground | `fg0`–`fg4` | `fg0`, `fg1` only |
| Background ramp, dark medium | `bg1` `3c3836`, `bg2` `504945` | `bg1` `32302f`, `bg3` `45403d` |
| Neutral accents (`cc241d` …) | yes | no |
| Terminal 0–15 | normal = neutral, bright = bright | normal = bright |

[morhetz/gruvbox]: https://github.com/morhetz/gruvbox
[sainnhe/gruvbox-material]: https://github.com/sainnhe/gruvbox-material
[catppuccin/palette]: https://github.com/catppuccin/palette
[folke/tokyonight.nvim]: https://github.com/folke/tokyonight.nvim
[catppuccin/bat]: https://github.com/catppuccin/bat
[mkutlak/claude-code-catppuccin]: https://github.com/mkutlak/claude-code-catppuccin

<!-- BEGIN GENERATED: theme -->
<!-- Generated from modules/aspects/core/theme.nix; edit the marked Nix block instead. -->
## Choosing a theme

Every Home Manager user has the option `theme.name`, set in the user
aspect, e.g. `modules/users/mrolli.nix`:

```nix
homeManager.theme.name = "gruvbox-material-dark-soft";
```

Apps read the chosen theme from the read-only `config.theme.current`
(`colors`, `ansi`, `palette`, `appearance`, …). Switching means changing the
name and rebuilding; running apps pick it up on reload or restart.
<!-- END GENERATED: theme -->

<!-- GENERATED SOURCE: theme -->
[Source: `modules/aspects/core/theme.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/core/theme.nix)
<!-- END GENERATED SOURCE: theme -->
