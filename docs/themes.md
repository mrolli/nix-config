# Themes

Colour themes live as plain data in `modules/_lib/themes/`, outside
`import-tree`. Each theme is copied from its upstream source, not adapted.
Load one by name:

```nix
(import ../../_lib/themes).gruvbox-dark-hard
```

The relative path depends on the importing file. A per-user `theme.name`
setting that switches all apps at once is planned but not built yet.

## Available themes

| Family | Names | Source |
| --- | --- | --- |
| Gruvbox | `gruvbox-{dark,light}-{hard,medium,soft}` | [morhetz/gruvbox] |
| Gruvbox Material | `gruvbox-material-{dark,light}-{hard,medium,soft}` | [sainnhe/gruvbox-material] |
| Gruvbox Material, `mix` | `gruvbox-material-mix-{dark,light}-{hard,medium,soft}` | [sainnhe/gruvbox-material] |
| Gruvbox Material, `original` | `gruvbox-material-original-{dark,light}-{hard,medium,soft}` | [sainnhe/gruvbox-material] |

Aliases name the upstream defaults:

| Alias | Theme |
| --- | --- |
| `gruvbox-dark` | `gruvbox-dark-medium` |
| `gruvbox-light` | `gruvbox-light-medium` |
| `gruvbox-material-dark` | `gruvbox-material-dark-medium` |
| `gruvbox-material-light` | `gruvbox-material-light-medium` |

Gruvbox Material's default palette `material` carries no palette word.

## Structure of a theme

| Key | Content |
| --- | --- |
| `name` | Theme name, as listed above |
| `family` | `gruvbox` or `gruvbox-material` |
| `appearance` | `dark` or `light` |
| `contrast` | `hard`, `medium` or `soft` |
| `foreground` | `material`, `mix`, `original`; `null` for Gruvbox |
| `source` | Upstream repository |
| `palette` | Upstream colour names and values, family-specific |
| `ansi` | Terminal colours 0–15, as upstream maps them |
| `muted` | Darker, calmer accents (red … aqua, orange); Gruvbox: its neutral set, Gruvbox Material: same as `colors` |
| `colors` | Common keys every theme provides; apps read these |

Colours are hex strings without `#`, e.g. `"1d2021"`.

`colors` keys: `bg`, `bg1`, `bg2`, `bg3`, `fg`, `fg_dim`, `gray`, `red`,
`green`, `yellow`, `blue`, `purple`, `aqua`, `orange`, `selection_bg`.

`modules/_lib/themes/default.nix` checks every theme for these keys, hex values
and 16 `ansi` entries; a broken theme fails evaluation.

## Files

- `gruvbox.nix`: the `s:gb` table and the dark/light and contrast rules of
  `colors/gruvbox.vim`.
- `gruvbox-material.nix`: the tables of `gruvbox_material#get_palette` and the
  terminal mapping of `colors/gruvbox-material.vim`.
- `default.nix`: builds all variants and aliases, validates them.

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
