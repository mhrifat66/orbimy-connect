# The Orbimy Connect mark

An orbit ring around a centre dot, with a satellite dot on the ring: the
phone and the PC in one orbit. Orange on dark navy.

| File | What it is |
|---|---|
| `icon.svg` | The full-color app icon: navy tile, warm glow, orange rim |
| `icon-flat.svg` | The same without the glow and highlights, for flat contexts |
| `icon-mono.svg` | The mark alone in white, for one-color uses (notifications, themed icons) |
| `icon-512.png` | `icon.svg` at 512 × 512 |

The apps draw the mark themselves from the same geometry:
`desktop/app/src/mark.rs` (the Windows icon, tray and notifications at every
size) and `android/app/src/main/res/drawable/ic_launcher_*.xml` and
`ic_notification.xml`.

Colors (brand palette, `docs/design/tokens.json`): tile `#14161F`, glow
`#332012`, ring and centre dot `#FF6A1A`, satellite `#F7F6F4`.

Orbimy Connect is based on NectarLink; this mark is its own, per the
upstream [trademark policy](../../TRADEMARKS.md).
