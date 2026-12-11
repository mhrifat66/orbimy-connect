// SPDX-License-Identifier: GPL-3.0-or-later
//! The Orbimy Connect mark (`assets/brand/icon.svg`): a tilted orange orbit
//! ring around a centre dot, with an off-white satellite dot on the ring, on
//! a dark navy tile with a warm glow. Drawn in code at any pixel size: the
//! tray, window and toast icons at runtime, and the executable's icon at
//! build time (`build.rs` includes this file), so every size is sharp
//! without bitmap assets. At 32 px and below the strokes are heavier and the
//! tile fills more of the square, as in the hand-tuned small sizes.
//!
//! The one-colour glyph (tray, menu bar, symbolic icon, the app's own mark)
//! draws the same ring and dots in one colour, bolder below 32 device
//! pixels ([`KNOCKOUT_FROM`]) where finer strokes would break up.

/// Dark navy tile, its glow, the orange rim and ring, and the satellite
/// (docs/design/tokens.json, brand palette).
const TILE: [f32; 3] = rgb(0x14, 0x16, 0x1F);
const GLOW: [f32; 3] = rgb(0x33, 0x20, 0x12);
const RIM: [f32; 3] = rgb(0xFF, 0x6A, 0x1A);
const ORANGE: [f32; 3] = rgb(0xFF, 0x6A, 0x1A);
const SATELLITE: [f32; 3] = rgb(0xF7, 0xF6, 0xF4);

/// The orbit ring in a 100×100 design grid, before the tilt: an ellipse
/// with these radii around the centre, and the satellite dot on it.
const RING_RX: f32 = 36.0;
const RING_RY: f32 = 15.0;
const SATELLITE_CENTRE: (f32, f32) = (79.49, 41.40);
/// The tilt, degrees (counterclockwise on screen).
#[cfg(test)]
const TILT: f32 = -25.0;
/// sin and cos of `-TILT`, written out: the platform maths libraries may
/// round `sin_cos` differently in the last bit, and every system must draw
/// the same pixels (the build and `cargo xtask icons` compare them).
const TILT_SIN: f32 = 0.422_618_26;
const TILT_COS: f32 = 0.906_307_8;

/// The one-colour glyph is scaled up from the tile's mark: without the tile
/// it spans about 80 of the 100 units, scaled to about 94.
const GLYPH_SCALE: f32 = 1.18;
/// From this many device pixels up, the one-colour glyph uses its finer
/// strokes; below it everything is bolder so it survives at tray sizes.
#[allow(dead_code)]
pub const KNOCKOUT_FROM: usize = 32;

/// Supersampling grid per pixel (SS×SS samples) for smooth edges.
const SS: usize = 4;

const fn rgb(r: u8, g: u8, b: u8) -> [f32; 3] {
    [r as f32, g as f32, b as f32]
}

/// Sizes in the design grid: the small sizes are drawn bolder.
struct Geometry {
    inset: f32,
    corner: f32,
    stroke: f32,
    drop: f32,
    satellite: f32,
}

impl Geometry {
    fn for_size(size: usize) -> Self {
        if size <= 32 {
            Geometry { inset: 2.0, corner: 20.0, stroke: 8.5, drop: 8.5, satellite: 7.5 }
        } else {
            Geometry { inset: 4.0, corner: 22.0, stroke: 7.0, drop: 7.5, satellite: 6.5 }
        }
    }
}

/// Renders the mark as straight-alpha RGBA, row by row, `size`×`size`.
pub fn render(size: usize) -> Vec<u8> {
    let g = Geometry::for_size(size);
    let unit = 100.0 / size as f32;
    let ring = Stroke::new(ring_points());
    let (sin, cos) = (TILT_SIN, TILT_COS);
    // The rim is at least about a pixel wide, so the tile keeps an edge on dark taskbars.
    let rim = (1.5f32).max(unit * 0.6);

    let mut out = vec![0u8; size * size * 4];
    for py in 0..size {
        for px in 0..size {
            let mut color = [0f32; 3];
            let mut covered = 0usize;
            for sy in 0..SS {
                for sx in 0..SS {
                    // The sample in the design grid.
                    let x = (px as f32 + (sx as f32 + 0.5) / SS as f32) * unit;
                    let y = (py as f32 + (sy as f32 + 0.5) / SS as f32) * unit;
                    let edge = rounded_square_distance(x, y, g.inset, g.corner);
                    if edge > 0.0 {
                        continue;
                    }
                    covered += 1;
                    // Undo the tilt to test against the upright ring.
                    let (dx, dy) = (x - 50.0, y - 50.0);
                    let (ux, uy) = (50.0 + dx * cos - dy * sin, 50.0 + dx * sin + dy * cos);
                    let half = g.stroke / 2.0;
                    let satellite = ((ux - SATELLITE_CENTRE.0).powi(2)
                        + (uy - SATELLITE_CENTRE.1).powi(2))
                    .sqrt();
                    let paint = if satellite <= g.satellite {
                        SATELLITE
                    } else if satellite <= g.satellite + 2.5 {
                        // The dark keyline that sets the satellite off the ring.
                        TILE
                    } else if (dx * dx + dy * dy).sqrt() <= g.drop {
                        ORANGE
                    } else if ring.within((ux, uy), half) {
                        ORANGE
                    } else if -edge <= rim {
                        mix(TILE, RIM, 0.35)
                    } else {
                        // The glow fades from the middle to the tile color at 40 units.
                        let t = ((dx * dx + dy * dy).sqrt() / 40.0).min(1.0);
                        mix(GLOW, TILE, t)
                    };
                    for c in 0..3 {
                        color[c] += paint[c];
                    }
                }
            }
            if covered == 0 {
                continue;
            }
            let i = (py * size + px) * 4;
            for c in 0..3 {
                out[i + c] = (color[c] / covered as f32).round() as u8;
            }
            out[i + 3] = ((covered as f32 / (SS * SS) as f32) * 255.0).round() as u8;
        }
    }
    out
}

/// The one-colour glyph's sizes in the design grid, before [`GLYPH_SCALE`].
struct GlyphGeometry {
    stroke: f32,
    drop: f32,
    satellite: f32,
}

impl GlyphGeometry {
    fn for_size(size: usize) -> Self {
        if size < KNOCKOUT_FROM {
            GlyphGeometry { stroke: 9.0, drop: 8.5, satellite: 7.5 }
        } else {
            GlyphGeometry { stroke: 7.5, drop: 7.5, satellite: 6.5 }
        }
    }
}

/// The mark in one colour, for the tray (#479): the ring and the two dots
/// only, no tile, a little larger so it fills the square like other tray
/// icons. Straight-alpha RGBA, `size`×`size`.
// Only the Windows tray and the macOS menu bar draw it; the build script and
// the other systems compile this file too.
#[allow(dead_code)]
pub fn render_glyph(size: usize, color: [u8; 3]) -> Vec<u8> {
    let g = GlyphGeometry::for_size(size);
    let unit = 100.0 / size as f32;
    let ring = Stroke::new(ring_points());
    let (sin, cos) = (TILT_SIN, TILT_COS);
    let half = g.stroke / 2.0;
    let mut out = vec![0u8; size * size * 4];
    for py in 0..size {
        for px in 0..size {
            let mut inside = 0usize;
            for sy in 0..SS {
                for sx in 0..SS {
                    let x = (px as f32 + (sx as f32 + 0.5) / SS as f32) * unit;
                    let y = (py as f32 + (sy as f32 + 0.5) / SS as f32) * unit;
                    // Back into the design grid, then undo the tilt.
                    let (dx, dy) = ((x - 50.0) / GLYPH_SCALE, (y - 50.0) / GLYPH_SCALE);
                    let (ux, uy) = (50.0 + dx * cos - dy * sin, 50.0 + dx * sin + dy * cos);
                    let centre = (dx * dx + dy * dy).sqrt();
                    let satellite = ((ux - SATELLITE_CENTRE.0).powi(2)
                        + (uy - SATELLITE_CENTRE.1).powi(2))
                    .sqrt();
                    if centre <= g.drop || satellite <= g.satellite || ring.within((ux, uy), half) {
                        inside += 1;
                    }
                }
            }
            if inside == 0 {
                continue;
            }
            let i = (py * size + px) * 4;
            out[i..i + 3].copy_from_slice(&color);
            out[i + 3] = ((inside as f32 / (SS * SS) as f32) * 255.0).round() as u8;
        }
    }
    out
}

/// The one-colour glyph as closed outlines in the 100×100 grid (y down),
/// tilted and scaled as [`render_glyph`] draws it, for vector uses: the
/// Linux symbolic icon and the app's own mark (`cargo xtask icons` writes
/// both). `large` picks the form drawn from [`KNOCKOUT_FROM`] device pixels
/// up. The ring is its outer and inner edges; the inner one winds the
/// other way, so a nonzero fill leaves the ring's hole empty and unites
/// the dots with it.
#[allow(dead_code)]
pub fn glyph_outlines(large: bool) -> Vec<Vec<(f32, f32)>> {
    let g = GlyphGeometry::for_size(if large { KNOCKOUT_FROM } else { 16 });
    let half = g.stroke / 2.0;
    let mut inner = ring_outline(-half);
    inner.reverse();
    let mut outlines = vec![ring_outline(half), inner];
    outlines.push(circle((50.0, 50.0), g.drop, 64));
    outlines.push(circle(SATELLITE_CENTRE, g.satellite, 64));
    // Upright design grid → the tilted, scaled glyph.
    for outline in &mut outlines {
        for p in outline.iter_mut() {
            let (ux, uy) = (p.0 - 50.0, p.1 - 50.0);
            let (dx, dy) = (ux * TILT_COS + uy * TILT_SIN, -ux * TILT_SIN + uy * TILT_COS);
            *p = (50.0 + dx * GLYPH_SCALE, 50.0 + dy * GLYPH_SCALE);
        }
    }
    outlines
}

/// One edge of the ring's stroke: the ellipse offset by `by` along its
/// outward normal (the gradient direction) at every sampled point.
fn ring_outline(by: f32) -> Vec<(f32, f32)> {
    ring_points()
        .into_iter()
        .take(128)
        .map(|p| {
            let (gx, gy) = ((p.0 - 50.0) / (RING_RX * RING_RX), (p.1 - 50.0) / (RING_RY * RING_RY));
            let len = (gx * gx + gy * gy).sqrt();
            (p.0 + by * gx / len, p.1 + by * gy / len)
        })
        .collect()
}

/// The outlines as SVG path data, scaled from the 100-unit grid to `grid`
/// units, with two decimals.
#[allow(dead_code)]
pub fn svg_path(outlines: &[Vec<(f32, f32)>], grid: f32) -> String {
    let scale = grid / 100.0;
    let mut d = String::new();
    for outline in outlines {
        for (i, p) in outline.iter().enumerate() {
            let command = if i == 0 { "M" } else { "L" };
            let x = number(p.0 * scale);
            let y = number(p.1 * scale);
            d.push_str(&format!("{command}{x} {y}"));
        }
        d.push('Z');
    }
    d
}

/// A coordinate with at most two decimals and no trailing zeros.
fn number(v: f32) -> String {
    let text = format!("{v:.2}");
    let text = text.trim_end_matches('0').trim_end_matches('.');
    if text == "-0" { "0".to_owned() } else { text.to_owned() }
}

/// The Linux symbolic icon (`desktop/packaging/linux/nectarlink-symbolic.svg`):
/// the small glyph, since panels draw it at 16 to 24 px, as a fill that
/// panels recolor (GNOME by its #bebebe, KDE Plasma by `ColorScheme-Text`).
#[allow(dead_code)]
pub fn symbolic_svg() -> String {
    format!(
        "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"16\" height=\"16\" viewBox=\"0 0 100 100\">\n\
         \x20 <style type=\"text/css\" id=\"current-color-scheme\">.ColorScheme-Text {{ color: #bebebe; }}</style>\n\
         \x20 <path class=\"ColorScheme-Text\" fill=\"currentColor\" d=\"{}\"/>\n\
         </svg>\n",
        svg_path(&glyph_outlines(false), 100.0)
    )
}

fn circle(centre: (f32, f32), radius: f32, steps: usize) -> Vec<(f32, f32)> {
    (0..steps)
        .map(|i| {
            let a = std::f32::consts::TAU * i as f32 / steps as f32;
            (centre.0 + a.cos() * radius, centre.1 + a.sin() * radius)
        })
        .collect()
}

/// Twice the signed area (positive: clockwise on a y-down screen).
#[allow(dead_code)]
fn signed_area(points: &[(f32, f32)]) -> f32 {
    let n = points.len();
    (0..n)
        .map(|i| {
            let (a, b) = (points[i], points[(i + 1) % n]);
            a.0 * b.1 - b.0 * a.1
        })
        .sum()
}

/// The mark as a PNG at `size` (zlib-compressed RGBA): the `.exe` icon's
/// 256 px frame and the Linux packages' hicolor icons.
#[allow(dead_code)]
pub fn render_png(size: usize) -> Vec<u8> {
    encode_png(&render(size), size)
}

/// Straight-alpha RGBA rows as a PNG.
#[allow(dead_code)]
pub fn encode_png(rgba: &[u8], size: usize) -> Vec<u8> {
    let side = u32::try_from(size).expect("an icon size");
    let mut raw = Vec::with_capacity((size * 4 + 1) * size);
    for row in rgba.chunks_exact(size * 4) {
        // Filter type 0: the row as is.
        raw.push(0);
        raw.extend_from_slice(row);
    }
    let mut ihdr = Vec::with_capacity(13);
    ihdr.extend_from_slice(&side.to_be_bytes());
    ihdr.extend_from_slice(&side.to_be_bytes());
    // 8 bits per channel, RGBA, deflate, no filter variants, not interlaced.
    ihdr.extend_from_slice(&[8, 6, 0, 0, 0]);
    let mut png = b"\x89PNG\r\n\x1a\n".to_vec();
    for (kind, data) in [
        (b"IHDR", ihdr),
        (b"IDAT", miniz_oxide::deflate::compress_to_vec_zlib(&raw, 9)),
        (b"IEND", Vec::new()),
    ] {
        png.extend_from_slice(&u32::try_from(data.len()).expect("small").to_be_bytes());
        let start = png.len();
        png.extend_from_slice(kind);
        png.extend_from_slice(&data);
        let crc = crc32(&png[start..]);
        png.extend_from_slice(&crc.to_be_bytes());
    }
    png
}

/// CRC-32 (ISO 3309), as PNG chunks use.
fn crc32(bytes: &[u8]) -> u32 {
    let mut crc = 0xFFFF_FFFFu32;
    for &byte in bytes {
        crc ^= u32::from(byte);
        for _ in 0..8 {
            crc = if crc & 1 != 0 { (crc >> 1) ^ 0xEDB8_8320 } else { crc >> 1 };
        }
    }
    !crc
}

fn mix(a: [f32; 3], b: [f32; 3], t: f32) -> [f32; 3] {
    [a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t]
}

/// How far (x, y) is outside the rounded square from `inset` to
/// `100 - inset` with corner radius `r` (negative inside).
fn rounded_square_distance(x: f32, y: f32, inset: f32, r: f32) -> f32 {
    let (lo, hi) = (inset + r, 100.0 - inset - r);
    let qx = (x.clamp(lo, hi) - x).abs();
    let qy = (y.clamp(lo, hi) - y).abs();
    if x > lo && x < hi || y > lo && y < hi {
        // Along a straight side.
        let to_x = (x - inset).min(100.0 - inset - x);
        let to_y = (y - inset).min(100.0 - inset - y);
        return -to_x.min(to_y);
    }
    (qx * qx + qy * qy).sqrt() - r
}

/// The orbit ring as points close enough together to measure against:
/// the ellipse sampled every step, closed back at its start.
fn ring_points() -> Vec<(f32, f32)> {
    const STEPS: usize = 128;
    (0..=STEPS)
        .map(|i| {
            let a = std::f32::consts::TAU * i as f32 / STEPS as f32;
            (50.0 + RING_RX * a.cos(), 50.0 + RING_RY * a.sin())
        })
        .collect()
}

/// The ring as a polyline, with the box around its points. Most samples are
/// far from the ring, and the box rules them out without measuring every
/// segment.
struct Stroke {
    points: Vec<(f32, f32)>,
    min: (f32, f32),
    max: (f32, f32),
}

impl Stroke {
    fn new(points: Vec<(f32, f32)>) -> Self {
        let mut min = (f32::INFINITY, f32::INFINITY);
        let mut max = (f32::NEG_INFINITY, f32::NEG_INFINITY);
        for &(x, y) in &points {
            min = (min.0.min(x), min.1.min(y));
            max = (max.0.max(x), max.1.max(y));
        }
        Stroke { points, min, max }
    }

    /// Whether `p` is at most `half` from the ring. Every segment lies in the
    /// box, so a point more than `half` outside it is too far. The extra unit
    /// is far more than any rounding, so the answer is always the one
    /// measuring every segment gives.
    fn within(&self, p: (f32, f32), half: f32) -> bool {
        let margin = half + 1.0;
        if p.0 < self.min.0 - margin
            || p.0 > self.max.0 + margin
            || p.1 < self.min.1 - margin
            || p.1 > self.max.1 + margin
        {
            return false;
        }
        self.points.windows(2).any(|w| {
            // The same test for each segment's own box.
            let (a, b) = (w[0], w[1]);
            if p.0 < a.0.min(b.0) - margin
                || p.0 > a.0.max(b.0) + margin
                || p.1 < a.1.min(b.1) - margin
                || p.1 > a.1.max(b.1) + margin
            {
                return false;
            }
            dist_to_segment(p, a, b) <= half
        })
    }
}

fn dist_to_segment(p: (f32, f32), a: (f32, f32), b: (f32, f32)) -> f32 {
    let (dx, dy) = (b.0 - a.0, b.1 - a.1);
    let len2 = dx * dx + dy * dy;
    let t = if len2 == 0.0 { 0.0 } else { (((p.0 - a.0) * dx + (p.1 - a.1) * dy) / len2).clamp(0.0, 1.0) };
    let (qx, qy) = (a.0 + t * dx, a.1 + t * dy);
    ((p.0 - qx).powi(2) + (p.1 - qy).powi(2)).sqrt()
}

#[cfg(test)]
mod tests {
    use super::*;

    fn pixel(img: &[u8], size: usize, x: usize, y: usize) -> [u8; 4] {
        let i = (y * size + x) * 4;
        [img[i], img[i + 1], img[i + 2], img[i + 3]]
    }

    #[test]
    fn corners_are_transparent_and_the_dot_sits_in_the_middle() {
        let size = 64;
        let img = render(size);
        assert_eq!(img.len(), size * size * 4);
        assert_eq!(pixel(&img, size, 0, 0)[3], 0, "rounded corner");
        let middle = pixel(&img, size, 32, 32);
        assert_eq!(middle, [0xFF, 0x6A, 0x1A, 255], "the centre dot");
        // Near the top edge, above the ring: the dark navy tile.
        let tile = pixel(&img, size, 32, 8);
        assert!(tile[0] < 0x80 && tile[3] == 255, "{tile:?}");
    }

    #[test]
    fn the_ring_and_satellite_are_drawn() {
        let size = 128;
        let img = render(size);
        let orange = |p: [u8; 4]| p[0] > 0xF0 && p[1] < 0x90 && p[3] == 255;
        // Somewhere left and right of the centre dot there's ring ink.
        let left = (8..56).any(|x| orange(pixel(&img, size, x, 64)) || orange(pixel(&img, size, x, 76)));
        let right = (72..120).any(|x| orange(pixel(&img, size, x, 64)) || orange(pixel(&img, size, x, 52)));
        assert!(left && right);
        // The off-white satellite sits on the ring in the top-right.
        let satellite = (64..128).any(|x| {
            (0..64).any(|y| {
                let p = pixel(&img, size, x, y);
                p[0] > 0xF0 && p[1] > 0xF0 && p[3] == 255
            })
        });
        assert!(satellite, "satellite dot");
    }

    #[test]
    fn the_glyph_is_one_colour_on_nothing() {
        for size in [16, 20, 24, 32] {
            let img = render_glyph(size, [255, 255, 255]);
            assert_eq!(pixel(&img, size, 0, 0)[3], 0, "corner at {size}");
            let c = size / 2;
            assert_eq!(pixel(&img, size, c, c), [255, 255, 255, 255], "centre dot at {size}");
            assert!(img.chunks(4).all(|p| p[3] == 0 || p[..3] == [255, 255, 255]));
            // The ring: something drawn in the left and the right third.
            let drawn =
                |x0: usize, x1: usize| (0..size).any(|y| (x0..x1).any(|x| pixel(&img, size, x, y)[3] > 128));
            assert!(drawn(0, size / 3) && drawn(size * 2 / 3, size), "ring at {size}");
        }
    }

    #[test]
    fn the_tilt_constants_match_the_angle() {
        let (sin, cos) = (-TILT.to_radians()).sin_cos();
        assert!((sin - TILT_SIN).abs() < 1e-6 && (cos - TILT_COS).abs() < 1e-6);
    }

    #[test]
    fn the_glyph_is_bolder_below_32_px() {
        for size in [16, 20, 24] {
            assert!(GlyphGeometry::for_size(size).stroke > GlyphGeometry::for_size(32).stroke);
        }
        // At every size the centre dot and the ring are there, with clear
        // space between them along the minor axis.
        for size in [32, 48, 64, 128] {
            let img = render_glyph(size, [255, 255, 255]);
            let c = size / 2;
            assert_eq!(pixel(&img, size, c, c)[3], 255, "centre dot at {size}");
            let drawn =
                |x0: usize, x1: usize| (0..size).any(|y| (x0..x1).any(|x| pixel(&img, size, x, y)[3] > 128));
            assert!(drawn(0, size / 3) && drawn(size * 2 / 3, size), "ring at {size}");
        }
    }

    /// Whether `p` is inside `outline` (even-odd).
    fn contains(outline: &[(f32, f32)], p: (f32, f32)) -> bool {
        let mut inside = false;
        for i in 0..outline.len() {
            let (a, b) = (outline[i], outline[(i + 1) % outline.len()]);
            if (a.1 > p.1) != (b.1 > p.1) && p.0 < a.0 + (p.1 - a.1) / (b.1 - a.1) * (b.0 - a.0) {
                inside = !inside;
            }
        }
        inside
    }

    #[test]
    fn the_outlines_cover_what_the_raster_glyph_fills() {
        for (large, size) in [(false, 24), (true, 64)] {
            let outlines = glyph_outlines(large);
            assert_eq!(outlines.len(), 4, "the ring's two edges and the two dots");
            assert!(signed_area(&outlines[1]) < 0.0, "the ring's inner edge winds back");
            assert!(
                [&outlines[0], &outlines[2], &outlines[3]].iter().all(|o| signed_area(o) > 0.0),
                "the rest wind one way"
            );
            let img = render_glyph(size, [255, 255, 255]);
            let unit = 100.0 / size as f32;
            for y in 0..size {
                for x in 0..size {
                    let p = ((x as f32 + 0.5) * unit, (y as f32 + 0.5) * unit);
                    // A nonzero fill: the inner edge cancels the outer one
                    // in the ring's hole.
                    let winding: i32 = outlines
                        .iter()
                        .map(|o| {
                            if contains(o, p) {
                                if signed_area(o) > 0.0 { 1 } else { -1 }
                            } else {
                                0
                            }
                        })
                        .sum();
                    let filled = winding != 0;
                    let alpha = pixel(&img, size, x, y)[3];
                    // Edge pixels may go either way; solid ones must agree.
                    if alpha == 255 {
                        assert!(filled, "({x}, {y}) at {size}: raster ink, no outline");
                    } else if alpha == 0 {
                        assert!(!filled, "({x}, {y}) at {size}: outline, no raster ink");
                    }
                }
            }
        }
    }

    #[test]
    fn the_symbolic_icon_is_a_recolourable_fill() {
        let svg = symbolic_svg();
        assert!(svg.contains("ColorScheme-Text") && svg.contains("#bebebe") && svg.contains("currentColor"));
        assert!(!svg.contains("stroke"));
        assert_eq!(svg.matches('Z').count(), 4);
        // The checked-in copy (packages and the Linux tray use it) is current;
        // `cargo xtask icons` rewrites it.
        let checked_in = include_str!("../../packaging/linux/nectarlink-symbolic.svg");
        assert_eq!(checked_in.replace("\r\n", "\n"), svg, "run `cargo xtask icons`");
    }

    #[test]
    fn the_png_holds_the_rendered_pixels() {
        let size = 48;
        let png = render_png(size);
        assert_eq!(&png[..8], b"\x89PNG\r\n\x1a\n");
        assert_eq!(&png[12..16], b"IHDR");
        assert_eq!(u32::from_be_bytes(png[16..20].try_into().unwrap()), 48);
        // Every chunk's CRC checks out, and the image data inflates to the rows.
        let mut at = 8;
        let mut data = Vec::new();
        while at < png.len() {
            let len = u32::from_be_bytes(png[at..at + 4].try_into().unwrap()) as usize;
            let body = &png[at + 4..at + 8 + len];
            let crc = u32::from_be_bytes(png[at + 8 + len..at + 12 + len].try_into().unwrap());
            assert_eq!(crc32(body), crc);
            if &body[..4] == b"IDAT" {
                data.extend_from_slice(&body[4..]);
            }
            at += 12 + len;
        }
        let raw = miniz_oxide::inflate::decompress_to_vec_zlib(&data).unwrap();
        let rgba = render(size);
        assert_eq!(raw.len(), (size * 4 + 1) * size);
        for (row, pixels) in raw.chunks(size * 4 + 1).zip(rgba.chunks(size * 4)) {
            assert_eq!(row[0], 0);
            assert_eq!(&row[1..], pixels);
        }
    }

    #[test]
    fn the_mark_keeps_the_orbimy_brand_palette() {
        // Mahamudul's brand: orange on dark navy, off-white satellite.
        assert_eq!(ORANGE, rgb(0xFF, 0x6A, 0x1A));
        assert_eq!(RIM, ORANGE);
        assert_eq!(TILE, rgb(0x14, 0x16, 0x1F));
        assert_eq!(SATELLITE, rgb(0xF7, 0xF6, 0xF4));
    }

    #[test]
    fn renders_every_tray_size() {
        for size in [16, 20, 24, 32, 48, 64, 256] {
            let img = render(size);
            assert!(img.chunks(4).any(|p| p[3] == 255), "{size}px has an opaque tile");
        }
    }
}
