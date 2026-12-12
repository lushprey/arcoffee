import QtQuick
import QtQuick.Shapes

// The Arcoffee wordmark from logo-paths.svg, shaded into five horizontal bands
// from the theme's accent to match the shutdown icon (omarchy-theme-logo-colors).
// The wordmark is a 91x18 pixel grid (15-unit pixels, 1365x270 path space);
// 819x162 puts each pixel on a 9px grid, about the 800px width of Plymouth's logo.png.
Item {
  id: logo

  property color color

  width: 819
  height: 162

  readonly property string wordmarkPath: "M30 0h105v30h15v180h-15v15h-15v15h-15v-105h-45v105h-45v-105h-15v-30h15v-90h15z M195 0h105v30h15v75h-15v15h-15v15h-60v15h90v90h-15v15h-15v15h-15v-90h-45v90h-45v-90h-15v-30h15v-15h-15v-30h15v-90h15z M360 0h105v30h15v30h-15v15h-15v15h-15v-60h-45v180h45v-60h15v15h15v15h15v30h-15v15h-15v15h-105v-225h15z M525 0h105v15h15v195h-15v15h-15v15h-75v-15h-15v-15h-15v-195h15z M705 0h120v30h15v30h-15v15h-15v15h-15v-60h-60v75h45v30h-45v105h-45v-105h-30v-15h15v-15h15v-90h15z M870 0h120v30h15v30h-15v15h-15v15h-15v-60h-60v75h45v30h-45v105h-45v-105h-30v-15h15v-15h15v-90h15z M1035 0h120v30h15v30h-15v15h-15v15h-15v-60h-60v75h45v30h-45v75h60v-60h15v15h15v15h15v45h-15v15h-135v-105h-30v-15h15v-15h15v-90h15z M1230 0h120v30h15v30h-15v15h-15v15h-15v-60h-60v75h45v30h-45v75h60v-60h15v15h15v15h15v45h-15v15h-135v-105h-30v-15h15v-15h15v-90h15z M60 30v75h45v-75z M225 30v75h45v-75z M555 30v180h45v-180z"

  // Same five-step lightness and saturation curve as omarchy-theme-logo-colors,
  // mapped onto the wordmark's 18-row pixel grid (rows 0..4, 5..6, 7..10, 11..13, 14..17).
  readonly property var bands: {
    const h = color.hslHue < 0 ? 0 : color.hslHue
    const l = color.hslLightness
    const s = color.hslSaturation
    const mid = Math.max(0.45, Math.min(0.72, l))
    const l0 = Math.min(0.92, mid + (1 - mid) * 0.62)
    const l1 = Math.min(0.84, mid + (1 - mid) * 0.30)
    const l3 = Math.max(0.28, mid * 0.66)
    const l4 = Math.max(0.18, mid * 0.38)
    return [
      { start: 0, end: 5, color: Qt.hsla(h, s, l0, 1) },
      { start: 5, end: 7, color: Qt.hsla(h, s, l1, 1) },
      { start: 7, end: 11, color: Qt.hsla(h, s, mid, 1) },
      { start: 11, end: 14, color: Qt.hsla(h, s * 0.65, l3, 1) },
      { start: 14, end: 18, color: Qt.hsla(h, s * 0.50, l4, 1) }
    ]
  }

  Repeater {
    model: logo.bands

    Item {
      required property var modelData

      x: 0
      y: logo.height * modelData.start / 18
      width: logo.width
      height: logo.height * modelData.end / 18 - y
      clip: true

      Shape {
        y: -parent.y
        width: logo.width
        height: logo.height

        ShapePath {
          fillColor: modelData.color
          strokeColor: "transparent"
          fillRule: ShapePath.OddEvenFill
          scale: Qt.size(logo.width / 1365, logo.height / 270)

          PathSvg {
            path: logo.wordmarkPath
          }
        }
      }
    }
  }
}
