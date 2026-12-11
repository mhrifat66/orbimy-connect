// SPDX-License-Identifier: GPL-3.0-or-later
// Generated from docs/design/icons.json by `cargo xtask icons`. Do not edit.
pragma Singleton
import QtQuick

// The app's icons. Glyphs are Material Symbols Rounded code points, each a
// one-character string, for Icon's `name`; the marks are filled outlines on
// a 24×24 grid for PathIcon.
QtObject {
    // The bundled icon font (assets/icons), renamed so an installed copy of
    // Material Symbols can't stand in for it.
    readonly property string fontFamily: "Material Symbols Rounded NL"
    // Glyphs that point one way: Icon flips them in right-to-left layouts.
    readonly property var mirrored: ({ "\ue0b2": true, "\ue0b4": true, "\ue0b5": true, "\ue14a": true, "\ue15a": true, "\ue163": true, "\ue166": true, "\ue241": true, "\ue5cb": true, "\ue5cc": true, "\ue89e": true })
    // The stroke drawings the glyphs had before Material Symbols, SVG paths on
    // a 24×24 grid (round caps and joins), by glyph: Icon draws these instead.
    // Glyphs added since have none and are drawn as glyphs.
    readonly property var strokes: ({
        "\ue02b": "M12 19v3M15 9.34V5a3 3 0 0 0-5.68-1.33M16.95 16.95A7 7 0 0 1 5 12v-2M18.89 13.23A7 7 0 0 0 19 12v-2M2 2l20 20M9 9v3a3 3 0 0 0 5.12 2.12", // micOff
        "\ue034": "M6 4h3a1 1 0 0 1 1 1v14a1 1 0 0 1-1 1H6a1 1 0 0 1-1-1V5a1 1 0 0 1 1-1zM15 4h3a1 1 0 0 1 1 1v14a1 1 0 0 1-1 1h-3a1 1 0 0 1-1-1V5a1 1 0 0 1 1-1z", // pause
        "\ue037": "M6 5a2 2 0 0 1 3.01-1.73l11 6.99a2 2 0 0 1 0 3.48l-11 7A2 2 0 0 1 6 19z", // play
        "\ue044": "M6.03 4.29A2 2 0 0 0 3 6v12a2 2 0 0 0 3.03 1.72l10-6a2 2 0 0 0 0-3.44zM20 5v14", // skipNext
        "\ue045": "M17.97 4.29A2 2 0 0 1 21 6v12a2 2 0 0 1-3.03 1.72l-10-6a2 2 0 0 1 0-3.44zM4 5v14", // skipPrevious
        "\ue047": "M7.5 6h9A1.5 1.5 0 0 1 18 7.5v9a1.5 1.5 0 0 1-1.5 1.5h-9A1.5 1.5 0 0 1 6 16.5v-9A1.5 1.5 0 0 1 7.5 6z", // stopSquare
        "\ue04b": "M4 6h10a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2zM16 10.5l5.25-3.06a.5.5 0 0 1 .75.43v8.26a.5.5 0 0 1-.75.43L16 13.5", // video
        "\ue04d": "M11 4.7a.7.7 0 0 0-1.2-.5L6.4 7.6A1.4 1.4 0 0 1 5.4 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.4a1.4 1.4 0 0 1 1 .4l3.4 3.4a.7.7 0 0 0 1.2-.5zM16 9a5 5 0 0 1 0 6", // volumeDown
        "\ue04f": "M11 4.7a.7.7 0 0 0-1.2-.5L6.4 7.6A1.4 1.4 0 0 1 5.4 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.4a1.4 1.4 0 0 1 1 .4l3.4 3.4a.7.7 0 0 0 1.2-.5zM16.5 9.5l5 5M21.5 9.5l-5 5", // soundOff
        "\ue050": "M11 4.7a.7.7 0 0 0-1.2-.5L6.4 7.6A1.4 1.4 0 0 1 5.4 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.4a1.4 1.4 0 0 1 1 .4l3.4 3.4a.7.7 0 0 0 1.2-.5zM16 9a5 5 0 0 1 0 6M19.36 18.36a9 9 0 0 0 0-12.72", // speaker, volumeUp
        "\ue056": "M21 12a9 9 0 1 1-9-9 9.75 9.75 0 0 1 6.74 2.74L21 8M21 3v5h-5", // forward10
        "\ue059": "M3 12a9 9 0 1 0 9-9 9.75 9.75 0 0 0-6.74 2.74L3 8M3 3v5h5", // rewind10
        "\ue061": "M12 6a6 6 0 1 0 0 12 6 6 0 0 0 0-12z", // record
        "\ue069": "M4 4h16a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2zM2 8h20M6 4v4M10 4v4", // window
        "\ue0b2": "M7 17L17 7M9 7h8v8", // callOutgoing
        "\ue0b4": "M3 8l6 6 5-5 7 7M3 14V8h6", // callMissed
        "\ue0b5": "M17 7L7 17M7 9v8h8", // callIncoming
        "\ue0bc": "M5.2 4.5a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M11.2 4.5a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M17.2 4.5a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M5.2 10a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M11.2 10a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M17.2 10a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M5.2 15.5a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M11.2 15.5a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M17.2 15.5a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0M11.2 20.5a.8.8 0 1 0 1.6 0 .8.8 0 1 0-1.6 0", // dialpad
        "\ue0c9": "M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2zM8 8.5h8M8 12.5h5", // messages
        "\ue145": "M12 5v14M5 12h14", // plus
        "\ue14a": "M10 5a2 2 0 0 0-1.34.52l-6.33 5.74a1 1 0 0 0 0 1.48l6.33 5.74A2 2 0 0 0 10 19h10a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2zM12 9l6 6M18 9l-6 6", // backspace
        "\ue14d": "M10 8h10a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H10a2 2 0 0 1-2-2V10a2 2 0 0 1 2-2zM4 16a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2", // copy
        "\ue14f": "M9 2h6a1 1 0 0 1 1 1v2a1 1 0 0 1-1 1H9a1 1 0 0 1-1-1V3a1 1 0 0 1 1-1zM16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2", // clipboard
        "\ue159": "M4 4h16a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2zM22 6l-10 7L2 6", // mail
        "\ue163": "M14.54 21.69a.5.5 0 0 0 .94-.02l6.5-19a.5.5 0 0 0-.64-.64l-19 6.5a.5.5 0 0 0-.02.94l7.93 3.18a2 2 0 0 1 1.11 1.11zM21.85 2.15L10.91 13.09", // send
        "\ue16f": "M18.84 12.25l1.72-1.71a5 5 0 0 0-7.07-7.07l-1.72 1.71M5.17 11.75l-1.71 1.71a5 5 0 0 0 7.07 7.07l1.71-1.71M8 2v3M2 8h3M16 19v3M19 16h3", // unlink
        "\ue1a5": "M4 6h12a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2zM21.5 10v4", // battery
        "\ue1a7": "M7 7l10 10-5 5V2l5 5L7 17", // bluetooth
        "\ue1e0": "M10 3v4M14 3v4M7 7h10v5a2 2 0 0 1-2 2H9a2 2 0 0 1-2-2zM12 14v7", // usb
        "\ue201": "M7.5 2h9A2.5 2.5 0 0 1 19 4.5V13M19 17v2.5a2.5 2.5 0 0 1-2.5 2.5h-9A2.5 2.5 0 0 1 5 19.5V5M10 18.5h4M2 2l20 20", // screenOff
        "\ue202": "M4.5 19v-2M9.5 19v-6M14.5 19v-10M19.5 19V5", // signal
        "\ue226": "M16 6l-8.41 8.59a2 2 0 0 0 2.83 2.83l8.41-8.59a4 4 0 1 0-5.66-5.66l-8.38 8.55a6 6 0 1 0 8.49 8.49l8.38-8.55", // attach
        "\ue241": "M9 6h11M9 12h11M9 18h11M4.5 6h.01M4.5 12h.01M4.5 18h.01", // listBullets
        "\ue262": "M4 7V4h16v3M12 4v16M9 20h6", // text
        "\ue2c7": "M20 20a2 2 0 0 0 2-2V8a2 2 0 0 0-2-2h-7.9a2 2 0 0 1-1.69-.9L9.6 3.9A2 2 0 0 0 7.93 3H4a2 2 0 0 0-2 2v13a2 2 0 0 0 2 2z", // folder
        "\ue30c": "M4 3h16a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2zM8 21h8M12 17v4", // desktop
        "\ue312": "M4 5h16a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V7a2 2 0 0 1 2-2zM6 9.5h1.5M10 9.5h1.5M14 9.5h1.5M17.5 9.5H19M7 14h10", // keyboard
        "\ue31d": "M12 2a3 3 0 0 1 3 3v7a3 3 0 0 1-6 0V5a3 3 0 0 1 3-3zM19 10v2a7 7 0 0 1-14 0v-2M12 19v3", // mic
        "\ue321": "M6 5h12a2 2 0 0 1 2 2v8.5a2 2 0 0 0 .21.9l1.07 2.15a1 1 0 0 1-.9 1.45H3.62a1 1 0 0 1-.9-1.45L3.79 16.4A2 2 0 0 0 4 15.5V7a2 2 0 0 1 2-2zM3.95 16h16.1", // laptop
        "\ue3a5": "M8 3h11a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2zM4 7v11a3 3 0 0 0 3 3h11", // glass
        "\ue3ab": "M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8zM12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41", // brightness
        "\ue3f4": "M4 5a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2zM8.5 10a1.5 1.5 0 1 0 0-3 1.5 1.5 0 0 0 0 3zM4 17l4.5-4.5a1.5 1.5 0 0 1 2.12 0L14 16l2.5-2.5a1.5 1.5 0 0 1 2.12 0L20 15", // photo
        "\ue405": "M9 18V5l12-2v13M9 18a3 3 0 1 1-6 0 3 3 0 0 1 6 0zM21 16a3 3 0 1 1-6 0 3 3 0 0 1 6 0z", // music
        "\ue40a": "M12 22a1 1 0 0 1 0-20 10 9 0 0 1 10 9 5 5 0 0 1-5 5h-2.25a1.75 1.75 0 0 0-1.4 2.8l.3.4a1.75 1.75 0 0 1-1.4 2.8zM13 6.5a.6.6 0 1 0 1.2 0 .6.6 0 1 0-1.2 0M17 10.5a.6.6 0 1 0 1.2 0 .6.6 0 1 0-1.2 0M6 12.5a.6.6 0 1 0 1.2 0 .6.6 0 1 0-1.2 0M8 7.5a.6.6 0 1 0 1.2 0 .6.6 0 1 0-1.2 0", // palette
        "\ue412": "M14 4a2 2 0 0 1 1.76 1.05l.49.9A2 2 0 0 0 18 7h2a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V9a2 2 0 0 1 2-2h2a2 2 0 0 0 1.76-1.05l.49-.9A2 2 0 0 1 10 4zM12 10a3 3 0 1 0 0 6 3 3 0 0 0 0-6z", // camera
        "\ue51c": "M20.99 12.49a9 9 0 1 1-9.47-9.47c.4-.02.62.46.4.8a6 6 0 0 0 8.27 8.27c.34-.22.82 0 .8.4z", // moon
        "\ue5c3": "M4.5 3h4A1.5 1.5 0 0 1 10 4.5v4A1.5 1.5 0 0 1 8.5 10h-4A1.5 1.5 0 0 1 3 8.5v-4A1.5 1.5 0 0 1 4.5 3zM15.5 3h4A1.5 1.5 0 0 1 21 4.5v4a1.5 1.5 0 0 1-1.5 1.5h-4A1.5 1.5 0 0 1 14 8.5v-4A1.5 1.5 0 0 1 15.5 3zM4.5 14h4a1.5 1.5 0 0 1 1.5 1.5v4A1.5 1.5 0 0 1 8.5 21h-4A1.5 1.5 0 0 1 3 19.5v-4A1.5 1.5 0 0 1 4.5 14zM15.5 14h4a1.5 1.5 0 0 1 1.5 1.5v4a1.5 1.5 0 0 1-1.5 1.5h-4a1.5 1.5 0 0 1-1.5-1.5v-4a1.5 1.5 0 0 1 1.5-1.5z", // apps
        "\ue5cb": "M15 18l-6-6 6-6", // back
        "\ue5cc": "M9 18l6-6-6-6", // chevronRight
        "\ue5cd": "M18 6L6 18M6 6l12 12", // close
        "\ue5ce": "M18 15l-6-6-6 6", // chevronUp
        "\ue5cf": "M6 9l6 6 6-6", // chevronDown
        "\ue5d3": "M5 12a1 1 0 1 0 2 0 1 1 0 1 0-2 0M11 12a1 1 0 1 0 2 0 1 1 0 1 0-2 0M17 12a1 1 0 1 0 2 0 1 1 0 1 0-2 0", // more
        "\ue5d5": "M3 12a9 9 0 0 1 15-6.7L21 8M21 3v5h-5M21 12a9 9 0 0 1-15 6.7L3 16M3 21v-5h5", // refresh
        "\ue63e": "M2 8.82a15 15 0 0 1 20 0M5 12.86a10 10 0 0 1 14 0M8.5 16.43a5 5 0 0 1 7 0M11.5 19.8a.5.5 0 1 0 1 0 .5.5 0 1 0-1 0", // wifi
        "\ue65f": "M4 14a1 1 0 0 1-.78-1.63l9.9-10.2a.5.5 0 0 1 .86.46l-1.92 6.02A1 1 0 0 0 13 10h7a1 1 0 0 1 .78 1.63l-9.9 10.2a.5.5 0 0 1-.86-.46l1.92-6.02A1 1 0 0 0 11 14z", // sparkle
        "\ue668": "M20 6L9 17l-5-5", // check
        "\ue798": "M12 3a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11zM8.5 9a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11zM15.5 9a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11z", // colorDrop
        "\ue7ba": "M7.5 2h9A2.5 2.5 0 0 1 19 4.5v15a2.5 2.5 0 0 1-2.5 2.5h-9A2.5 2.5 0 0 1 5 19.5v-15A2.5 2.5 0 0 1 7.5 2zM10 18.5h4", // phone
        "\ue7f5": "M10.27 21a2 2 0 0 0 3.46 0M3.26 15.33A1 1 0 0 0 4 17h16a1 1 0 0 0 .74-1.67C19.41 13.96 18 12.5 18 8A6 6 0 0 0 6 8c0 4.5-1.41 5.96-2.74 7.33z", // bell
        "\ue7f7": "M10.27 21a2 2 0 0 0 3.46 0M3.26 15.33A1 1 0 0 0 4 17h16a1 1 0 0 0 .74-1.67C19.41 13.96 18 12.5 18 8A6 6 0 0 0 6 8c0 4.5-1.41 5.96-2.74 7.33zM4 2C2.8 3.7 2 5.7 2 8M20 2c1.2 1.7 2 3.7 2 6", // ring
        "\ue80d": "M18 8a3 3 0 1 0 0-6 3 3 0 0 0 0 6zM6 15a3 3 0 1 0 0-6 3 3 0 0 0 0 6zM18 22a3 3 0 1 0 0-6 3 3 0 0 0 0 6zM8.59 13.51l6.83 3.98M15.41 6.51l-6.82 3.98", // share
        "\ue85d": "M9 2h6a1 1 0 0 1 1 1v2a1 1 0 0 1-1 1H9a1 1 0 0 1-1-1V3a1 1 0 0 1 1-1zM16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2M8.5 11h7M8.5 14.5h7M8.5 18h4.5", // clipboardList
        "\ue86f": "M16 18l6-6-6-6M8 6l-6 6 6 6", // code
        "\ue871": "M5 3h4a2 2 0 0 1 2 2v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2zM15 3h4a2 2 0 0 1 2 2v2a2 2 0 0 1-2 2h-4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2zM15 11h4a2 2 0 0 1 2 2v6a2 2 0 0 1-2 2h-4a2 2 0 0 1-2-2v-6a2 2 0 0 1 2-2zM5 15h4a2 2 0 0 1 2 2v2a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-2a2 2 0 0 1 2-2z", // deck
        "\ue873": "M15 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7zM14 2v4a2 2 0 0 0 2 2h4", // file
        "\ue87a": "M12 2a10 10 0 1 0 0 20 10 10 0 0 0 0-20zM16.24 7.76l-2.12 6.36-6.36 2.12 2.12-6.36 6.36-2.12z", // compass
        "\ue87e": "M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7z", // heart
        "\ue88e": "M12 2a10 10 0 1 0 0 20 10 10 0 0 0 0-20zM12 16v-4M11.6 8a.4.4 0 1 0 .8 0 .4.4 0 1 0-.8 0", // info
        "\ue899": "M5 11h14a2 2 0 0 1 2 2v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2zM7 11V7a5 5 0 0 1 10 0v4M12 15.5v2", // lock
        "\ue89e": "M15 3h6v6M10 14L21 3M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6", // openExternal
        "\ue8b3": "M4 12a8 8 0 1 0 8-8 8.7 8.7 0 0 0-6 2.4L4 8.5M4 4v4.5h4.5M12 7.5v4.5l3.2 1.8", // history
        "\ue8b8": "M12 9a3 3 0 1 0 0 6 3 3 0 0 0 0-6zM9.67 4.14a2.34 2.34 0 0 1 4.66 0 2.34 2.34 0 0 0 3.32 1.91 2.34 2.34 0 0 1 2.33 4.03 2.34 2.34 0 0 0 0 3.84 2.34 2.34 0 0 1-2.33 4.03 2.34 2.34 0 0 0-3.32 1.91 2.34 2.34 0 0 1-4.66 0 2.34 2.34 0 0 0-3.32-1.91 2.34 2.34 0 0 1-2.33-4.03 2.34 2.34 0 0 0 0-3.84 2.34 2.34 0 0 1 2.33-4.03 2.34 2.34 0 0 0 3.32-1.91z", // settings
        "\ue8f5": "M10.73 5.08a10.74 10.74 0 0 1 11.2 6.57 1 1 0 0 1 0 .7 10.75 10.75 0 0 1-1.44 2.49M14.08 14.16a3 3 0 0 1-4.24-4.24M17.48 17.5a10.75 10.75 0 0 1-15.42-5.15 1 1 0 0 1 0-.7 10.75 10.75 0 0 1 4.45-5.14M2 2l20 20", // eyeOff
        "\ue92e": "M3 6h18M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2M10 11v6M14 11v6", // trash
        "\ue945": "M8 5a1 1 0 1 0 2 0 1 1 0 1 0-2 0M8 12a1 1 0 1 0 2 0 1 1 0 1 0-2 0M8 19a1 1 0 1 0 2 0 1 1 0 1 0-2 0M14 5a1 1 0 1 0 2 0 1 1 0 1 0-2 0M14 12a1 1 0 1 0 2 0 1 1 0 1 0-2 0M14 19a1 1 0 1 0 2 0 1 1 0 1 0-2 0", // grip
        "\ue997": "M12 3a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11zM8.5 9a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11zM15.5 9a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11z", // colorSwatch
        "\ue9b2": "M3 10a2 2 0 0 1 .71-1.53l7-6a2 2 0 0 1 2.58 0l7 6A2 2 0 0 1 21 10v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2zM9 21v-6a2 2 0 0 1 2-2h2a2 2 0 0 1 2 2v6", // home
        "\ue9de": "M9 11l3 3L22 4M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11", // checkSquare
        "\ue9e0": "M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10zM9 12l2 2 4-4", // shield
        "\ue9f5": "M7 7h10a5 5 0 0 1 0 10H7A5 5 0 0 1 7 7zM10 12a3 3 0 1 1-6 0 3 3 0 0 1 6 0z", // toggleOff
        "\ue9f6": "M7 7h10a5 5 0 0 1 0 10H7A5 5 0 0 1 7 7zM20 12a3 3 0 1 1-6 0 3 3 0 0 1 6 0z", // toggleOn
        "\uea07": "M12 2a10 10 0 1 0 0 20 10 10 0 0 0 0-20zM2 12h20M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20", // globe
        "\uea0b": "M4 14a1 1 0 0 1-.78-1.63l9.9-10.2a.5.5 0 0 1 .86.46l-1.92 6.02A1 1 0 0 0 13 10h7a1 1 0 0 1 .78 1.63l-9.9 10.2a.5.5 0 0 1-.86-.46l1.92-6.02A1 1 0 0 0 11 14z", // bolt
        "\uea19": "M4 19.5A2.5 2.5 0 0 1 6.5 17H20M4 19.5A2.5 2.5 0 0 0 6.5 22H20V2H6.5A2.5 2.5 0 0 0 4 4.5v15zM8 7h8M8 11h6", // book
        "\ueb8e": "M4 17l6-6-6-6M12 19h8", // terminal
        "\uef49": "M3 10.2v3.6a1.2 1.2 0 0 0 1.2 1.2H7l8.6 4.6a.6.6 0 0 0 .9-.5V4.9a.6.6 0 0 0-.9-.5L7 9H4.2A1.2 1.2 0 0 0 3 10.2zM7 15l1.6 4.6M20 9.5a3.5 3.5 0 0 1 0 5", // megaphone, whatsNew
        "\uef6b": "M4 3h3a1 1 0 0 1 1 1v3a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1zM17 3h3a1 1 0 0 1 1 1v3a1 1 0 0 1-1 1h-3a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1zM4 16h3a1 1 0 0 1 1 1v3a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1v-3a1 1 0 0 1 1-1zM16 16h4v4h-4zM12 4v4M4 12h4M12 12h4M12 16v4M20 12h-1", // qr
        "\uef7a": "M11 3a8 8 0 1 0 0 16 8 8 0 0 0 0-16zM21 21l-4.34-4.34", // search
        "\uefef": "M10 2v2M14 2v2M6 2v2M16 8a1 1 0 0 1 1 1v8a4 4 0 0 1-4 4H7a4 4 0 0 1-4-4V9a1 1 0 0 1 1-1h14a4 4 0 1 1 0 8h-1", // coffee
        "\uf00b": "M17 2a1 1 0 0 1 1 1v4a3 3 0 0 1-.6 1.8l-.6.8A4 4 0 0 0 16 12v8a2 2 0 0 1-2 2h-4a2 2 0 0 1-2-2v-8a4 4 0 0 0-.8-2.4l-.6-.8A3 3 0 0 1 6 7V3a1 1 0 0 1 1-1zM6 6h12M12 13v1", // flashlight
        "\uf083": "M21.73 18l-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3zM12 9v4M11.6 17a.4.4 0 1 0 .8 0 .4.4 0 1 0-.8 0", // warning
        "\uf090": "M12 15V3M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4M7 10l5 5 5-5", // download
        "\uf097": "M21.17 6.81a1 1 0 0 0-3.98-3.98L3.84 16.17a2 2 0 0 0-.5.83l-1.32 4.35a.5.5 0 0 0 .62.62l4.35-1.32a2 2 0 0 0 .83-.5zM15 5l4 4", // edit
        "\uf09a": "M11.53 2.3a.53.53 0 0 1 .95 0l2.31 4.68a2.12 2.12 0 0 0 1.6 1.16l5.16.75a.53.53 0 0 1 .3.9l-3.74 3.64a2.12 2.12 0 0 0-.61 1.88l.88 5.14a.53.53 0 0 1-.77.56l-4.62-2.43a2.12 2.12 0 0 0-1.97 0l-4.62 2.43a.53.53 0 0 1-.77-.56l.88-5.14a2.12 2.12 0 0 0-.61-1.88L2.16 9.8a.53.53 0 0 1 .3-.9l5.16-.76a2.12 2.12 0 0 0 1.6-1.16z", // star
        "\uf0bc": "M10.68 13.31a16 16 0 0 0 3.41 2.6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7 2 2 0 0 1 1.72 2v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.42 19.42 0 0 1-3.33-2.67m-2.67-3.34a19.79 19.79 0 0 1-3.07-8.63A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91M22 2L2 22", // callEnd
        "\uf0d3": "M12 11a4 4 0 1 0 0-8 4 4 0 0 0 0 8zM19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2", // person
        "\uf0d4": "M13.83 16.57a1 1 0 0 0 1.21-.3l.36-.47A2 2 0 0 1 17 15h3a2 2 0 0 1 2 2v3a2 2 0 0 1-2 2A18 18 0 0 1 2 4a2 2 0 0 1 2-2h3a2 2 0 0 1 2 2v3a2 2 0 0 1-.8 1.6l-.47.35a1 1 0 0 0-.29 1.23 14 14 0 0 0 6.39 6.39z", // call
        "\uf10d": "M12 17v5M9 10.76a2 2 0 0 1-1.11 1.79l-1.78.9A2 2 0 0 0 5 15.24V16a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1v-.76a2 2 0 0 0-1.11-1.79l-1.78-.9A2 2 0 0 1 15 10.76V7a1 1 0 0 1 1-1 2 2 0 0 0 0-4H8a2 2 0 0 0 0 4 1 1 0 0 1 1 1z", // pin
        "\uf1ce": "M15 3h6v6M9 21H3v-6M21 3l-7 7M3 21l7-7", // resize
        "\uf1db": "M20 10c0 4.99-5.54 10.19-7.4 11.8a1 1 0 0 1-1.2 0C9.54 20.19 4 14.99 4 10a8 8 0 0 1 16 0M12 7a3 3 0 1 0 0 6 3 3 0 0 0 0-6z", // location
        "\uf206": "M4 8V6a2 2 0 0 1 2-2h2M16 4h2a2 2 0 0 1 2 2v2M20 16v2a2 2 0 0 1-2 2h-2M8 20H6a2 2 0 0 1-2-2v-2M7 8h10v8H7zM9.5 11h5M9.5 13.5h3.5", // scan
        "\uf2d5": "M8 3h7a2 2 0 0 1 2 2v6M16 21H9a2 2 0 0 1-2-2v-6M3 8l4-4 4 4M7 4v6a2 2 0 0 0 2 2M21 16l-4 4-4-4M17 20v-6a2 2 0 0 0-2-2", // rotate
        "\uf2df": "M12 17H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h13a2 2 0 0 1 2 2v2M6 21h6M9 17v4M16.5 9h3.5a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2h-3.5a2 2 0 0 1-2-2v-8a2 2 0 0 1 2-2zM17.5 18h1.5", // mirror
        "\uf500": "M12 3L2 8l10 5 10-5-10-5zM2 13l10 5 10-5M2 18l10 5 10-5", // shelf
        "\uf64d": "M15 3h6v6M10 14L21 3M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6", // popOut
        "\uf732": "M4 4h16a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2zM9 7.5h6", // island
        "\uf8c7": "M12 2v10M18.4 6.6a9 9 0 1 1-12.77.04", // power
    })

    readonly property string apps: "\ue5c3" // apps
    readonly property string archive: "\ue149" // archive
    readonly property string arrowDown: "\ue5db" // arrow_downward
    readonly property string arrowUp: "\ue5d8" // arrow_upward
    readonly property string attach: "\ue226" // attach_file
    readonly property string back: "\ue5cb" // chevron_left
    readonly property string backspace: "\ue14a" // backspace
    readonly property string battery: "\ue1a5" // battery_full
    readonly property string bell: "\ue7f5" // notifications
    readonly property string bluetooth: "\ue1a7" // bluetooth
    readonly property string bolt: "\uea0b" // bolt
    readonly property string book: "\uea19" // menu_book
    readonly property string brightness: "\ue3ab" // brightness_6
    readonly property string call: "\uf0d4" // call
    readonly property string callEnd: "\uf0bc" // call_end
    readonly property string callIncoming: "\ue0b5" // call_received
    readonly property string callMissed: "\ue0b4" // call_missed
    readonly property string callOutgoing: "\ue0b2" // call_made
    readonly property string camera: "\ue412" // photo_camera
    readonly property string check: "\ue668" // check
    readonly property string checkSquare: "\ue9de" // check_box
    readonly property string chevronDown: "\ue5cf" // expand_more
    readonly property string chevronRight: "\ue5cc" // chevron_right
    readonly property string chevronUp: "\ue5ce" // expand_less
    readonly property string clipboard: "\ue14f" // content_paste
    readonly property string clipboardList: "\ue85d" // assignment
    readonly property string close: "\ue5cd" // close
    readonly property string code: "\ue86f" // code
    readonly property string coffee: "\uefef" // coffee
    readonly property string colorDrop: "\ue798" // water_drop
    readonly property string colorSwatch: "\ue997" // colors
    readonly property string columns: "\uf847" // view_column_2
    readonly property string compass: "\ue87a" // explore
    readonly property string copy: "\ue14d" // content_copy
    readonly property string deck: "\ue871" // dashboard
    readonly property string desktop: "\ue30c" // desktop_windows
    readonly property string dialpad: "\ue0bc" // dialpad
    readonly property string download: "\uf090" // download
    readonly property string edit: "\uf097" // edit
    readonly property string eyeOff: "\ue8f5" // visibility_off
    readonly property string file: "\ue873" // description
    readonly property string flashlight: "\uf00b" // flashlight_on
    readonly property string folder: "\ue2c7" // folder
    readonly property string forward10: "\ue056" // forward_10
    readonly property string gamepad: "\uea28" // sports_esports
    readonly property string glass: "\ue3a5" // blur_on
    readonly property string globe: "\uea07" // language
    readonly property string grip: "\ue945" // drag_indicator
    readonly property string heart: "\ue87e" // favorite
    readonly property string history: "\ue8b3" // history
    readonly property string home: "\ue9b2" // home
    readonly property string info: "\ue88e" // info
    readonly property string island: "\uf732" // top_panel_open
    readonly property string keyboard: "\ue312" // keyboard
    readonly property string laptop: "\ue321" // laptop_windows
    readonly property string listBullets: "\ue241" // format_list_bulleted
    readonly property string location: "\uf1db" // location_on
    readonly property string lock: "\ue899" // lock
    readonly property string magnifierOff: "\uea76" // search_off
    readonly property string mail: "\ue159" // mail
    readonly property string megaphone: "\uef49" // campaign
    readonly property string messages: "\ue0c9" // chat
    readonly property string mic: "\ue31d" // mic
    readonly property string micOff: "\ue02b" // mic_off
    readonly property string minimize: "\ue931" // minimize
    readonly property string mirror: "\uf2df" // mobile_screen_share
    readonly property string moon: "\ue51c" // dark_mode
    readonly property string more: "\ue5d3" // more_horiz
    readonly property string music: "\ue405" // music_note
    readonly property string openExternal: "\ue89e" // open_in_new
    readonly property string palette: "\ue40a" // palette
    readonly property string pause: "\ue034" // pause
    readonly property string person: "\uf0d3" // person
    readonly property string phone: "\ue7ba" // smartphone
    readonly property string photo: "\ue3f4" // image
    readonly property string pin: "\uf10d" // push_pin
    readonly property string play: "\ue037" // play_arrow
    readonly property string plus: "\ue145" // add
    readonly property string popOut: "\uf64d" // pip
    readonly property string power: "\uf8c7" // power_settings_new
    readonly property string qr: "\uef6b" // qr_code
    readonly property string record: "\ue061" // fiber_manual_record
    readonly property string redo: "\ue15a" // redo
    readonly property string refresh: "\ue5d5" // refresh
    readonly property string resize: "\uf1ce" // open_in_full
    readonly property string rewind10: "\ue059" // replay_10
    readonly property string ring: "\ue7f7" // notifications_active
    readonly property string rotate: "\uf2d5" // screen_rotation
    readonly property string scan: "\uf206" // qr_code_scanner
    readonly property string screenOff: "\ue201" // mobile_off
    readonly property string search: "\uef7a" // search
    readonly property string send: "\ue163" // send
    readonly property string settings: "\ue8b8" // settings
    readonly property string share: "\ue80d" // share
    readonly property string shelf: "\uf500" // stacks
    readonly property string shield: "\ue9e0" // shield
    readonly property string signal: "\ue202" // signal_cellular_alt
    readonly property string skipNext: "\ue044" // skip_next
    readonly property string skipPrevious: "\ue045" // skip_previous
    readonly property string soundOff: "\ue04f" // volume_off
    readonly property string sparkle: "\ue65f" // auto_awesome
    readonly property string speaker: "\ue050" // volume_up
    readonly property string star: "\uf09a" // star
    readonly property string stopSquare: "\ue047" // stop
    readonly property string switchCamera: "\uefeb" // cameraswitch
    readonly property string terminal: "\ueb8e" // terminal
    readonly property string text: "\ue262" // text_fields
    readonly property string toggleOff: "\ue9f5" // toggle_off
    readonly property string toggleOn: "\ue9f6" // toggle_on
    readonly property string trash: "\ue92e" // delete
    readonly property string turnRight: "\ueaab" // rotate_90_degrees_cw
    readonly property string unarchive: "\ue169" // unarchive
    readonly property string undo: "\ue166" // undo
    readonly property string unlink: "\ue16f" // link_off
    readonly property string usb: "\ue1e0" // usb
    readonly property string video: "\ue04b" // videocam
    readonly property string volumeDown: "\ue04d" // volume_down
    readonly property string volumeUp: "\ue050" // volume_up
    readonly property string warning: "\uf083" // warning
    readonly property string whatsNew: "\uef49" // campaign
    readonly property string wide: "\uf730" // width
    readonly property string wifi: "\ue63e" // wifi
    readonly property string window: "\ue069" // web_asset
    readonly property string zoomIn: "\ue8ff" // zoom_in
    readonly property string zoomOut: "\ue900" // zoom_out

    // The Orbimy Connect mark in one colour (desktop/app/src/mark.rs). PathIcon
    // draws `markLarge` from 32 device pixels up, with finer strokes
    // where there are enough pixels for them.
    readonly property string mark: "M22.39 7.15L22.53 7.49L22.62 7.83L22.67 8.18L22.69 8.54L22.67 8.89L22.61 9.24L22.53 9.58L22.42 9.92L22.29 10.26L22.13 10.59L21.95 10.92L21.75 11.25L21.53 11.58L21.28 11.9L21.02 12.22L20.74 12.53L20.45 12.85L20.13 13.16L19.8 13.47L19.45 13.78L19.09 14.08L18.72 14.37L18.33 14.67L17.92 14.95L17.51 15.24L17.08 15.51L16.64 15.78L16.2 16.04L15.74 16.3L15.28 16.54L14.81 16.78L14.33 17L13.85 17.22L13.37 17.43L12.89 17.63L12.4 17.81L11.91 17.99L11.43 18.15L10.94 18.3L10.46 18.44L9.98 18.56L9.5 18.67L9.03 18.77L8.57 18.85L8.11 18.92L7.66 18.98L7.22 19.02L6.79 19.04L6.37 19.05L5.95 19.05L5.55 19.02L5.16 18.99L4.78 18.93L4.41 18.86L4.06 18.76L3.71 18.65L3.38 18.51L3.06 18.36L2.76 18.17L2.48 17.96L2.22 17.72L1.98 17.46L1.78 17.16L1.61 16.85L1.47 16.51L1.38 16.17L1.33 15.82L1.31 15.46L1.33 15.11L1.39 14.76L1.47 14.42L1.58 14.08L1.71 13.74L1.87 13.41L2.05 13.08L2.25 12.75L2.47 12.42L2.72 12.1L2.98 11.78L3.26 11.47L3.55 11.15L3.87 10.84L4.2 10.53L4.55 10.22L4.91 9.92L5.28 9.63L5.67 9.33L6.08 9.05L6.49 8.76L6.92 8.49L7.36 8.22L7.8 7.96L8.26 7.7L8.72 7.46L9.19 7.22L9.67 7L10.15 6.78L10.63 6.57L11.11 6.37L11.6 6.19L12.09 6.01L12.57 5.85L13.06 5.7L13.54 5.56L14.02 5.44L14.5 5.33L14.97 5.23L15.43 5.15L15.89 5.08L16.34 5.02L16.78 4.98L17.21 4.96L17.63 4.95L18.05 4.95L18.45 4.98L18.84 5.01L19.22 5.07L19.59 5.14L19.94 5.24L20.29 5.35L20.62 5.49L20.94 5.64L21.24 5.83L21.52 6.04L21.78 6.28L22.02 6.54L22.22 6.84ZM20.06 8.18L20.02 8.12L19.97 8.07L19.9 8.01L19.81 7.94L19.7 7.87L19.57 7.81L19.41 7.74L19.23 7.68L19.02 7.63L18.79 7.58L18.53 7.54L18.26 7.52L17.96 7.5L17.65 7.5L17.32 7.5L16.97 7.52L16.61 7.56L16.24 7.6L15.85 7.66L15.45 7.73L15.05 7.82L14.63 7.91L14.21 8.02L13.78 8.15L13.35 8.28L12.92 8.42L12.48 8.58L12.05 8.75L11.61 8.92L11.18 9.11L10.74 9.31L10.32 9.51L9.89 9.72L9.48 9.94L9.07 10.17L8.67 10.41L8.28 10.64L7.9 10.89L7.53 11.14L7.18 11.39L6.84 11.65L6.51 11.9L6.2 12.16L5.91 12.42L5.63 12.68L5.38 12.93L5.14 13.18L4.92 13.43L4.72 13.67L4.54 13.91L4.39 14.14L4.25 14.36L4.14 14.56L4.05 14.76L3.98 14.94L3.92 15.1L3.89 15.25L3.87 15.38L3.86 15.49L3.87 15.58L3.88 15.65L3.89 15.71L3.92 15.77L3.94 15.82L3.98 15.88L4.03 15.93L4.1 15.99L4.19 16.06L4.3 16.13L4.43 16.19L4.59 16.26L4.77 16.32L4.98 16.37L5.21 16.42L5.47 16.46L5.74 16.48L6.04 16.5L6.35 16.5L6.68 16.5L7.03 16.48L7.39 16.44L7.76 16.4L8.15 16.34L8.55 16.27L8.95 16.18L9.37 16.09L9.79 15.98L10.22 15.85L10.65 15.72L11.08 15.58L11.52 15.42L11.95 15.25L12.39 15.08L12.82 14.89L13.26 14.69L13.68 14.49L14.11 14.28L14.52 14.06L14.93 13.83L15.33 13.59L15.72 13.36L16.1 13.11L16.47 12.86L16.82 12.61L17.16 12.35L17.49 12.1L17.8 11.84L18.09 11.58L18.37 11.32L18.62 11.07L18.86 10.82L19.08 10.57L19.28 10.33L19.46 10.09L19.61 9.86L19.75 9.64L19.86 9.44L19.95 9.24L20.02 9.06L20.08 8.9L20.11 8.75L20.13 8.62L20.14 8.51L20.13 8.42L20.12 8.35L20.11 8.29L20.08 8.23ZM14.18 10.98L14.27 11.2L14.34 11.43L14.38 11.66L14.4 11.89L14.4 12.13L14.38 12.37L14.33 12.6L14.26 12.82L14.17 13.04L14.06 13.25L13.93 13.44L13.77 13.63L13.61 13.79L13.42 13.94L13.23 14.07L13.02 14.18L12.8 14.27L12.57 14.34L12.34 14.38L12.11 14.4L11.87 14.4L11.63 14.38L11.4 14.33L11.18 14.26L10.96 14.17L10.75 14.06L10.56 13.93L10.37 13.77L10.21 13.61L10.06 13.42L9.93 13.23L9.82 13.02L9.73 12.8L9.66 12.57L9.62 12.34L9.6 12.11L9.6 11.87L9.62 11.63L9.67 11.4L9.74 11.18L9.83 10.96L9.94 10.75L10.07 10.56L10.23 10.37L10.39 10.21L10.58 10.06L10.77 9.93L10.98 9.82L11.2 9.73L11.43 9.66L11.66 9.62L11.89 9.6L12.13 9.6L12.37 9.62L12.6 9.67L12.82 9.74L13.04 9.83L13.25 9.94L13.44 10.07L13.63 10.23L13.79 10.39L13.94 10.58L14.07 10.77ZM20.46 5.36L20.54 5.56L20.6 5.76L20.64 5.96L20.66 6.17L20.66 6.38L20.64 6.59L20.6 6.79L20.54 6.99L20.45 7.18L20.36 7.36L20.24 7.54L20.11 7.7L19.96 7.84L19.8 7.98L19.62 8.09L19.44 8.19L19.24 8.27L19.04 8.33L18.84 8.36L18.63 8.38L18.42 8.38L18.22 8.36L18.01 8.32L17.81 8.26L17.62 8.18L17.44 8.08L17.26 7.96L17.1 7.83L16.96 7.68L16.83 7.52L16.71 7.34L16.61 7.16L16.54 6.97L16.48 6.77L16.44 6.56L16.42 6.35L16.42 6.15L16.44 5.94L16.48 5.73L16.54 5.54L16.62 5.34L16.72 5.16L16.84 4.99L16.97 4.83L17.12 4.68L17.28 4.55L17.46 4.43L17.64 4.34L17.83 4.26L18.03 4.2L18.24 4.16L18.45 4.14L18.66 4.14L18.86 4.16L19.07 4.2L19.27 4.27L19.46 4.35L19.64 4.45L19.81 4.56L19.97 4.7L20.12 4.84L20.25 5.01L20.37 5.18Z"
    readonly property string markLarge: "M22.2 7.24L22.33 7.55L22.41 7.87L22.46 8.2L22.47 8.53L22.46 8.87L22.41 9.2L22.33 9.53L22.22 9.85L22.09 10.18L21.94 10.5L21.77 10.82L21.57 11.14L21.35 11.45L21.12 11.77L20.86 12.08L20.59 12.39L20.3 12.7L19.99 13.01L19.66 13.31L19.32 13.61L18.96 13.91L18.59 14.21L18.2 14.5L17.8 14.78L17.39 15.06L16.97 15.33L16.53 15.6L16.09 15.86L15.64 16.11L15.18 16.35L14.71 16.59L14.24 16.81L13.77 17.03L13.29 17.23L12.81 17.43L12.33 17.61L11.84 17.79L11.36 17.95L10.88 18.09L10.4 18.23L9.93 18.35L9.46 18.46L8.99 18.56L8.53 18.64L8.08 18.71L7.64 18.77L7.2 18.81L6.78 18.83L6.37 18.84L5.96 18.83L5.57 18.81L5.19 18.78L4.82 18.72L4.46 18.65L4.12 18.56L3.78 18.45L3.47 18.32L3.17 18.17L2.88 18L2.61 17.8L2.37 17.57L2.15 17.32L1.96 17.05L1.8 16.76L1.67 16.45L1.59 16.13L1.54 15.8L1.53 15.47L1.54 15.13L1.59 14.8L1.67 14.47L1.78 14.15L1.91 13.82L2.06 13.5L2.23 13.18L2.43 12.86L2.65 12.55L2.88 12.23L3.14 11.92L3.41 11.61L3.7 11.3L4.01 10.99L4.34 10.69L4.68 10.39L5.04 10.09L5.41 9.79L5.8 9.5L6.2 9.22L6.61 8.94L7.03 8.67L7.47 8.4L7.91 8.14L8.36 7.89L8.82 7.65L9.29 7.41L9.76 7.19L10.23 6.97L10.71 6.77L11.19 6.57L11.67 6.39L12.16 6.21L12.64 6.05L13.12 5.91L13.6 5.77L14.07 5.65L14.54 5.54L15.01 5.44L15.47 5.36L15.92 5.29L16.36 5.23L16.8 5.19L17.22 5.17L17.63 5.16L18.04 5.17L18.43 5.19L18.81 5.22L19.18 5.28L19.54 5.35L19.88 5.44L20.22 5.55L20.53 5.68L20.83 5.83L21.12 6L21.39 6.2L21.63 6.43L21.85 6.68L22.04 6.95ZM20.24 8.07L20.19 7.99L20.12 7.92L20.04 7.84L19.93 7.77L19.81 7.69L19.66 7.61L19.48 7.54L19.29 7.48L19.06 7.42L18.82 7.37L18.56 7.33L18.27 7.3L17.97 7.29L17.65 7.28L17.31 7.29L16.95 7.31L16.59 7.35L16.21 7.39L15.81 7.45L15.41 7.53L15 7.61L14.58 7.71L14.16 7.82L13.72 7.94L13.29 8.08L12.85 8.22L12.41 8.38L11.97 8.55L11.53 8.73L11.09 8.91L10.65 9.11L10.22 9.32L9.8 9.53L9.38 9.76L8.96 9.99L8.56 10.22L8.17 10.47L7.78 10.71L7.41 10.96L7.05 11.22L6.71 11.48L6.38 11.74L6.06 12L5.77 12.26L5.49 12.52L5.22 12.78L4.98 13.04L4.76 13.29L4.55 13.54L4.37 13.79L4.21 14.02L4.07 14.25L3.95 14.47L3.85 14.67L3.78 14.87L3.72 15.05L3.68 15.21L3.66 15.36L3.65 15.48L3.65 15.6L3.67 15.7L3.69 15.78L3.72 15.86L3.76 15.93L3.81 16.01L3.88 16.08L3.96 16.16L4.07 16.23L4.19 16.31L4.34 16.39L4.52 16.46L4.71 16.52L4.94 16.58L5.18 16.63L5.44 16.67L5.73 16.7L6.03 16.71L6.35 16.72L6.69 16.71L7.05 16.69L7.41 16.65L7.79 16.61L8.19 16.55L8.59 16.47L9 16.39L9.42 16.29L9.84 16.18L10.28 16.06L10.71 15.92L11.15 15.78L11.59 15.62L12.03 15.45L12.47 15.27L12.91 15.09L13.35 14.89L13.78 14.68L14.2 14.47L14.62 14.24L15.04 14.01L15.44 13.78L15.83 13.53L16.22 13.29L16.59 13.04L16.95 12.78L17.29 12.52L17.62 12.26L17.94 12L18.23 11.74L18.51 11.48L18.78 11.22L19.02 10.96L19.24 10.71L19.45 10.46L19.63 10.21L19.79 9.98L19.93 9.75L20.05 9.53L20.15 9.33L20.22 9.13L20.28 8.95L20.32 8.79L20.34 8.64L20.35 8.52L20.35 8.4L20.33 8.3L20.31 8.22L20.28 8.14ZM13.92 11.1L14 11.3L14.06 11.5L14.1 11.7L14.12 11.91L14.12 12.12L14.1 12.32L14.06 12.53L14 12.73L13.92 12.92L13.82 13.1L13.7 13.27L13.57 13.43L13.42 13.58L13.26 13.71L13.08 13.83L12.9 13.92L12.7 14L12.5 14.06L12.3 14.1L12.09 14.12L11.88 14.12L11.68 14.1L11.47 14.06L11.27 14L11.08 13.92L10.9 13.82L10.73 13.7L10.57 13.57L10.42 13.42L10.29 13.26L10.17 13.08L10.08 12.9L10 12.7L9.94 12.5L9.9 12.3L9.88 12.09L9.88 11.88L9.9 11.68L9.94 11.47L10 11.27L10.08 11.08L10.18 10.9L10.3 10.73L10.43 10.57L10.58 10.42L10.74 10.29L10.92 10.17L11.1 10.08L11.3 10L11.5 9.94L11.7 9.9L11.91 9.88L12.12 9.88L12.32 9.9L12.53 9.94L12.73 10L12.92 10.08L13.1 10.18L13.27 10.3L13.43 10.43L13.58 10.58L13.71 10.74L13.83 10.92ZM20.21 5.48L20.28 5.65L20.33 5.82L20.36 6L20.38 6.18L20.38 6.36L20.36 6.54L20.32 6.72L20.27 6.89L20.2 7.06L20.11 7.22L20.01 7.37L19.9 7.51L19.77 7.63L19.63 7.75L19.48 7.85L19.32 7.93L19.15 8L18.98 8.05L18.8 8.08L18.62 8.1L18.44 8.1L18.26 8.08L18.08 8.05L17.91 7.99L17.74 7.92L17.58 7.84L17.43 7.73L17.3 7.62L17.17 7.49L17.05 7.35L16.96 7.2L16.87 7.04L16.8 6.87L16.75 6.7L16.72 6.52L16.7 6.34L16.7 6.16L16.72 5.98L16.76 5.81L16.81 5.63L16.88 5.47L16.97 5.31L17.07 5.16L17.18 5.02L17.31 4.89L17.45 4.78L17.6 4.68L17.76 4.59L17.93 4.53L18.1 4.47L18.28 4.44L18.46 4.42L18.64 4.42L18.82 4.44L19 4.48L19.17 4.53L19.34 4.6L19.49 4.69L19.64 4.79L19.78 4.91L19.91 5.03L20.02 5.17L20.12 5.32Z"
}
