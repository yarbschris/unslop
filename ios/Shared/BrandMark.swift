import CoreGraphics
import UIKit

/// The Unslop mark ("Frame"): crop marks around one focus dot. You choose what's in the
/// picture, and nothing else. Drawn in a 1024 × 1024 space, the app icon's size, and scaled to any rect.
/// `scripts/make-app-icon.swift` draws the same shapes for the app icon; keep the two in step.
enum BrandMark {
    static let canvas: CGFloat = 1024
    static let ground = UIColor(red: 0x2F / 255, green: 0x4B / 255, blue: 0xD8 / 255, alpha: 1) // accent
    static let mark = UIColor(red: 0xF4 / 255, green: 0xF3 / 255, blue: 0xEF / 255, alpha: 1)   // cream

    /// Stroke width of the crop marks, in canvas units.
    static let cornerStroke: CGFloat = 56
    /// Radius of the focus dot, in canvas units.
    static let dotRadius: CGFloat = 84

    /// The four crop marks, as open paths to stroke.
    static func corners(scale s: CGFloat, origin o: CGPoint = .zero) -> CGPath {
        let p = CGMutablePath()
        func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: o.x + x * s, y: o.y + y * s) }
        for arm in [[(222, 372), (222, 222), (372, 222)],
                    [(652, 222), (802, 222), (802, 372)],
                    [(802, 652), (802, 802), (652, 802)],
                    [(372, 802), (222, 802), (222, 652)]] {
            p.move(to: pt(CGFloat(arm[0].0), CGFloat(arm[0].1)))
            p.addLine(to: pt(CGFloat(arm[1].0), CGFloat(arm[1].1)))
            p.addLine(to: pt(CGFloat(arm[2].0), CGFloat(arm[2].1)))
        }
        return p
    }

    /// The focus dot in the centre, as a closed path to fill.
    static func dot(scale s: CGFloat, origin o: CGPoint = .zero) -> CGPath {
        let r = dotRadius * s
        return CGPath(ellipseIn: CGRect(x: o.x + 512 * s - r, y: o.y + 512 * s - r, width: 2 * r, height: 2 * r),
                      transform: nil)
    }

    /// Draws the mark into `rect` (square), optionally on its ground.
    static func draw(in ctx: CGContext, rect: CGRect, mark: UIColor = mark, ground: UIColor? = nil) {
        let s = min(rect.width, rect.height) / canvas
        let origin = CGPoint(x: rect.midX - canvas * s / 2, y: rect.midY - canvas * s / 2)
        if let ground {
            ctx.setFillColor(ground.cgColor)
            ctx.fill(rect)
        }
        ctx.setStrokeColor(mark.cgColor)
        ctx.setFillColor(mark.cgColor)
        ctx.setLineCap(.round)
        ctx.setLineJoin(.round)
        ctx.setLineWidth(cornerStroke * s)
        ctx.addPath(corners(scale: s, origin: origin))
        ctx.strokePath()
        ctx.addPath(dot(scale: s, origin: origin))
        ctx.fillPath()
    }

    /// The mark on its blue ground with rounded corners, like the app icon, at `side` points.
    static func tileImage(side: CGFloat) -> UIImage {
        UIGraphicsImageRenderer(size: CGSize(width: side, height: side)).image { context in
            let rect = CGRect(x: 0, y: 0, width: side, height: side)
            UIBezierPath(roundedRect: rect, cornerRadius: side * 0.2237).addClip()
            draw(in: context.cgContext, rect: rect, ground: ground)
        }
    }
}
