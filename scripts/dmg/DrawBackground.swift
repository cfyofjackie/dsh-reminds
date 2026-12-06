import AppKit

let width = 660
let height = 388
let ink = NSColor(srgbRed: 0.11, green: 0.14, blue: 0.18, alpha: 1)
let secondary = NSColor(srgbRed: 0.29, green: 0.33, blue: 0.38, alpha: 1)

func rect(_ x: CGFloat, _ top: CGFloat, _ w: CGFloat, _ h: CGFloat) -> CGRect {
    CGRect(x: x, y: CGFloat(height) - top - h, width: w, height: h)
}

func text(_ value: String, size: CGFloat, weight: NSFont.Weight,
          color: NSColor, top: CGFloat, x: CGFloat? = nil) {
    let string = NSAttributedString(string: value, attributes: [
        .font: NSFont.systemFont(ofSize: size, weight: weight),
        .foregroundColor: color
    ])
    let measured = string.size()
    let left = x ?? (CGFloat(width) - measured.width) / 2
    string.draw(at: rect(left, top, measured.width, measured.height).origin)
}

func drawBackground() {
    NSColor(srgbRed: 0.972, green: 0.976, blue: 0.98, alpha: 1).setFill()
    NSBezierPath(rect: rect(0, 0, CGFloat(width), CGFloat(height))).fill()
    text("将 DSH Always On 拖到 Applications", size: 24,
         weight: .semibold, color: ink, top: 26)

    let arrow = NSBezierPath()
    let y = CGFloat(height) - 150
    arrow.move(to: CGPoint(x: 302, y: y))
    arrow.line(to: CGPoint(x: 357, y: y))
    arrow.move(to: CGPoint(x: 344, y: y + 12))
    arrow.line(to: CGPoint(x: 357, y: y))
    arrow.line(to: CGPoint(x: 344, y: y - 12))
    arrow.lineWidth = 2.5
    arrow.lineCapStyle = .round
    arrow.lineJoinStyle = .round
    secondary.setStroke()
    arrow.stroke()

    NSColor(srgbRed: 0.919, green: 0.938, blue: 0.955, alpha: 1).setFill()
    NSBezierPath(roundedRect: rect(20, 262, 620, 106), xRadius: 13, yRadius: 13).fill()
    text("首次打开", size: 15, weight: .semibold, color: ink, top: 277, x: 41)
    text("此版本尚未经过 Apple 公证。若首次打开被拦截，请先确认下载来源。",
         size: 13.5, weight: .regular, color: secondary, top: 303, x: 41)
    text("前往「系统设置」→「隐私与安全性」，点按「仍要打开」。",
         size: 14, weight: .medium, color: ink, top: 329, x: 41)
}

let output = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
for scale in [1, 2] {
    let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: width * scale,
                                  pixelsHigh: height * scale, bitsPerSample: 8, samplesPerPixel: 4,
                                  hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB,
                                  bytesPerRow: 0, bitsPerPixel: 0)!
    bitmap.size = NSSize(width: width, height: height)
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
    drawBackground()
    NSGraphicsContext.restoreGraphicsState()
    try bitmap.representation(using: .tiff, properties: [:])!.write(
        to: output.appendingPathComponent("background-\(scale)x.tiff"))
}
