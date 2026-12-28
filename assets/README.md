# Vamp identity

## Concept

The mark is a start-repeat sign, the notation that opens a vamp, bent into a V: a thick bar, a thin bar and two dots. The bars are drawn as a pair of fangs that meet at one point, and the dots are the bite they leave. Read left to right it is also `V:`, a prompt waiting for the next command.

The fangs take the colour of the page (ink on light, bone on dark). The dots are always red.

The wordmark is drawn by hand as plain shapes, so no font is involved. Its `v` ends in the same sharp point as the mark and the descender of the `p` is cut like a tooth.

## Files

| File | Use |
| --- | --- |
| `logo/mark.svg`, `logo/wordmark.svg`, `logo/lockup.svg` | Follow the viewer's colour scheme through `prefers-color-scheme`. Use these on the web. |
| `logo/*-light.svg` | Fixed colours for light backgrounds. |
| `logo/*-dark.svg` | Fixed colours for dark backgrounds. |
| `icon/icon.svg` | App icon master, 1024 by 1024. |
| `icon/icon-small.svg` | Simplified icon for 16 to 32 px: heavier thin fang, larger dots, no lighting. |
| `icon/png/` | Icon renders at 16, 32, 64, 128, 256, 512 and 1024 px. |
| `icon/Vamp.icns` | macOS icon. |
| `icon/hicolor/` | Linux icon theme tree, installed under `share/icons/hicolor`. |
| `preview.svg`, `preview.png` | Overview sheet. |

## Palette

| Name | Hex | Use |
| --- | --- | --- |
| Night | `#140A0E` | Ink on light backgrounds, dark background |
| Oxblood | `#4A0A17` | Icon tile, deep accents |
| Blood | `#D90F2B` | Dots on light backgrounds |
| Arterial | `#FF3B4F` | Dots on dark backgrounds, highlights |
| Bone | `#F4ECE1` | Fangs and wordmark on dark backgrounds, light background |
| Ash | `#9A8C8C` | Secondary text |

## Clear space and minimum size

- Keep clear space on every side of the mark or lockup equal to a quarter of the mark's height (about three dot diameters). The SVG files carry only a small margin, so add the rest in layout.
- Mark: 24 px or 6 mm high at the least. Below that use `icon/icon-small.svg`, which is drawn for 16 px.
- Lockup: 24 px or 8 mm high at the least. Wordmark alone: 16 px or 5 mm high.
- Do not recolour the dots, stretch the mark, set it on a busy photograph or swap the two fangs.
- The app icon follows the macOS grid: an 824 px continuous-corner tile centred on a 1024 px canvas, with its own shadow. Do not crop it or add another shadow.

## Regenerating

The SVG files are the source. `build.sh` renders every PNG, the `.icns`, the hicolor tree and the preview sheet:

```sh
./assets/build.sh
```

It needs `rsvg-convert` (librsvg) and, for the `.icns`, `iconutil`, which ships with macOS. On Linux the `.icns` step is skipped.
