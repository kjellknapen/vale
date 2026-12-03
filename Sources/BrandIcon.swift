import AppKit

enum BrandIcon {
    static func image(_ name: String, size: CGFloat = 18) -> NSImage {
        let image = NSImage(size: NSSize(width: size, height: size), flipped: true) { _ in
            let transform = NSAffineTransform()
            transform.scale(by: size / 48)
            transform.concat()
            NSColor.labelColor.setFill()
            let path = NSBezierPath()
            switch name {
            case "cairn":
                for (x, y, width) in [(6.0, 34.0, 36.0), (12, 23, 24), (18, 12, 12)] {
                    polygon(path, [(x + 3, y), (x + width - 3, y), (x + width, y + 3), (x + width, y + 5), (x + width - 3, y + 8), (x + 3, y + 8), (x, y + 5), (x, y + 3)])
                }
            case "rill":
                path.move(to: NSPoint(x: 5, y: 12))
                for (x, y) in [(20.0, 12.0), (28, 20), (28, 28), (36, 36), (43, 36)] { path.line(to: NSPoint(x: x, y: y)) }
                NSColor.labelColor.setStroke()
                path.lineWidth = 6
                path.lineJoinStyle = .miter
                path.stroke()
                return true
            case "strata":
                for (x, y) in [(4.0, 8.0), (11, 20), (18, 32)] { path.appendRect(NSRect(x: x, y: y, width: 26, height: 8)) }
            case "cove":
                polygon(path, [(6, 8), (17, 8), (19, 14), (29, 14), (31, 8), (42, 8), (42, 40), (6, 40)])
                path.appendRect(NSRect(x: 12, y: 24, width: 24, height: 8))
                path.windingRule = .evenOdd
            default:
                polygon(path, [(4, 8), (17, 8), (24, 26), (31, 8), (44, 8), (44, 32), (4, 32)])
                path.appendRect(NSRect(x: 4, y: 36, width: 40, height: 4))
            }
            path.fill()
            return true
        }
        image.isTemplate = true
        return image
    }

    private static func polygon(_ path: NSBezierPath, _ points: [(Double, Double)]) {
        guard let first = points.first else { return }
        path.move(to: NSPoint(x: first.0, y: first.1))
        for (x, y) in points.dropFirst() { path.line(to: NSPoint(x: x, y: y)) }
        path.close()
    }
}
