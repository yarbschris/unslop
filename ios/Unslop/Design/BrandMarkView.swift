import SwiftUI

/// The Unslop mark (`BrandMark`) as a SwiftUI view, in the current foreground colour.
struct BrandMarkView: View {
    var color: Color = .white

    var body: some View {
        Canvas { context, size in
            let side = min(size.width, size.height)
            let s = side / BrandMark.canvas
            let origin = CGPoint(x: (size.width - side) / 2, y: (size.height - side) / 2)
            let shading = GraphicsContext.Shading.color(color)
            context.stroke(Path(BrandMark.corners(scale: s, origin: origin)), with: shading,
                           style: StrokeStyle(lineWidth: BrandMark.cornerStroke * s, lineCap: .round, lineJoin: .round))
            context.fill(Path(BrandMark.dot(scale: s, origin: origin)), with: shading)
        }
        .accessibilityHidden(true)
    }
}
