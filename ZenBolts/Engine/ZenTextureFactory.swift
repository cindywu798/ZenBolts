import SpriteKit
import UIKit

/// Procedural Retina texture atelier rendering Japanese Hinoki wood grain, Urushi lacquer,
/// hammered Kurogane iron, antique brushed brass bolts, keyhole plates, and winter frost crystals.
final class ZenTextureFactory {
    static let shared = ZenTextureFactory()

    private var boardCache: [BoardTheme: SKTexture] = [:]
    private var boltTexture: SKTexture?
    private var selectedBoltTexture: SKTexture?
    private var emptyHoleTexture: SKTexture?
    private var openHighlightTexture: SKTexture?
    private var lockedHoleTexture: SKTexture?
    private var frostCapTexture: SKTexture?
    private var keyIconTexture: SKTexture?

    private init() {}

    // MARK: - Material Palettes

    struct MaterialPalette {
        let baseTop: UIColor
        let baseBottom: UIColor
        let grain: UIColor
        let border: UIColor
        let bevelLight: UIColor
        let bevelShadow: UIColor
    }

    func palette(for material: PlankMaterial) -> MaterialPalette {
        switch material {
        case .hinoki:
            return MaterialPalette(
                baseTop: UIColor(red: 0.90, green: 0.79, blue: 0.62, alpha: 1),
                baseBottom: UIColor(red: 0.80, green: 0.65, blue: 0.45, alpha: 1),
                grain: UIColor(red: 0.66, green: 0.49, blue: 0.30, alpha: 0.24),
                border: UIColor(red: 0.54, green: 0.38, blue: 0.22, alpha: 0.90),
                bevelLight: UIColor(white: 1.0, alpha: 0.42),
                bevelShadow: UIColor(red: 0.34, green: 0.22, blue: 0.11, alpha: 0.32)
            )
        case .cedar:
            return MaterialPalette(
                baseTop: UIColor(red: 0.82, green: 0.58, blue: 0.38, alpha: 1),
                baseBottom: UIColor(red: 0.68, green: 0.43, blue: 0.24, alpha: 1),
                grain: UIColor(red: 0.45, green: 0.25, blue: 0.12, alpha: 0.25),
                border: UIColor(red: 0.42, green: 0.23, blue: 0.11, alpha: 0.92),
                bevelLight: UIColor(white: 1.0, alpha: 0.30),
                bevelShadow: UIColor(red: 0.26, green: 0.13, blue: 0.05, alpha: 0.35)
            )
        case .walnut:
            return MaterialPalette(
                baseTop: UIColor(red: 0.53, green: 0.37, blue: 0.24, alpha: 1),
                baseBottom: UIColor(red: 0.38, green: 0.24, blue: 0.15, alpha: 1),
                grain: UIColor(red: 0.22, green: 0.12, blue: 0.06, alpha: 0.34),
                border: UIColor(red: 0.24, green: 0.14, blue: 0.08, alpha: 0.95),
                bevelLight: UIColor(white: 1.0, alpha: 0.22),
                bevelShadow: UIColor(white: 0.0, alpha: 0.42)
            )
        case .urushi:
            return MaterialPalette(
                baseTop: UIColor(red: 0.80, green: 0.30, blue: 0.22, alpha: 1),
                baseBottom: UIColor(red: 0.60, green: 0.18, blue: 0.13, alpha: 1),
                grain: UIColor(red: 0.95, green: 0.62, blue: 0.45, alpha: 0.13),
                border: UIColor(red: 0.38, green: 0.10, blue: 0.07, alpha: 0.95),
                bevelLight: UIColor(white: 1.0, alpha: 0.36),
                bevelShadow: UIColor(red: 0.24, green: 0.05, blue: 0.04, alpha: 0.42)
            )
        case .indigo:
            return MaterialPalette(
                baseTop: UIColor(red: 0.27, green: 0.41, blue: 0.52, alpha: 1),
                baseBottom: UIColor(red: 0.18, green: 0.28, blue: 0.37, alpha: 1),
                grain: UIColor(red: 0.72, green: 0.84, blue: 0.94, alpha: 0.14),
                border: UIColor(red: 0.11, green: 0.18, blue: 0.25, alpha: 0.95),
                bevelLight: UIColor(white: 1.0, alpha: 0.28),
                bevelShadow: UIColor(white: 0.0, alpha: 0.40)
            )
        case .matcha:
            return MaterialPalette(
                baseTop: UIColor(red: 0.47, green: 0.59, blue: 0.45, alpha: 1),
                baseBottom: UIColor(red: 0.34, green: 0.45, blue: 0.32, alpha: 1),
                grain: UIColor(red: 0.84, green: 0.92, blue: 0.80, alpha: 0.15),
                border: UIColor(red: 0.21, green: 0.30, blue: 0.20, alpha: 0.92),
                bevelLight: UIColor(white: 1.0, alpha: 0.30),
                bevelShadow: UIColor(red: 0.12, green: 0.19, blue: 0.12, alpha: 0.35)
            )
        case .kurogane:
            return MaterialPalette(
                baseTop: UIColor(red: 0.36, green: 0.39, blue: 0.42, alpha: 1),
                baseBottom: UIColor(red: 0.21, green: 0.23, blue: 0.26, alpha: 1),
                grain: UIColor(white: 0.82, alpha: 0.12),
                border: UIColor(red: 0.12, green: 0.14, blue: 0.16, alpha: 0.96),
                bevelLight: UIColor(white: 0.95, alpha: 0.34),
                bevelShadow: UIColor(white: 0.0, alpha: 0.55)
            )
        }
    }

    // MARK: - Pegboard Backboard Texture

    func pegboardTexture(theme: BoardTheme, size: CGSize) -> SKTexture {
        if let cached = boardCache[theme] { return cached }

        let format = UIGraphicsImageRendererFormat()
        format.scale = 3.0
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: size, format: format)

        let image = renderer.image { ctx in
            let cg = ctx.cgContext
            let rect = CGRect(origin: .zero, size: size)
            let outerRadius: CGFloat = 24

            let (frameColor, bgTop, bgBottom, slatColor, brassColor): (UIColor, UIColor, UIColor, UIColor, UIColor) = {
                switch theme {
                case .hinokiStudio:
                    return (
                        UIColor(red: 0.48, green: 0.33, blue: 0.20, alpha: 1),
                        UIColor(red: 0.92, green: 0.84, blue: 0.72, alpha: 1),
                        UIColor(red: 0.86, green: 0.75, blue: 0.60, alpha: 1),
                        UIColor(red: 0.67, green: 0.52, blue: 0.34, alpha: 0.14),
                        UIColor(red: 0.78, green: 0.61, blue: 0.32, alpha: 1)
                    )
                case .kyotoCedar:
                    return (
                        UIColor(red: 0.30, green: 0.18, blue: 0.11, alpha: 1),
                        UIColor(red: 0.76, green: 0.58, blue: 0.41, alpha: 1),
                        UIColor(red: 0.64, green: 0.45, blue: 0.29, alpha: 1),
                        UIColor(red: 0.35, green: 0.20, blue: 0.09, alpha: 0.18),
                        UIColor(red: 0.84, green: 0.66, blue: 0.36, alpha: 1)
                    )
                case .midnightUrushi:
                    return (
                        UIColor(red: 0.16, green: 0.14, blue: 0.13, alpha: 1),
                        UIColor(red: 0.22, green: 0.20, blue: 0.19, alpha: 1),
                        UIColor(red: 0.15, green: 0.13, blue: 0.13, alpha: 1),
                        UIColor(red: 0.84, green: 0.67, blue: 0.35, alpha: 0.07),
                        UIColor(red: 0.86, green: 0.69, blue: 0.36, alpha: 1)
                    )
                }
            }()

            // Outer walnut/lacquer frame
            let outerPath = UIBezierPath(roundedRect: rect, cornerRadius: outerRadius)
            frameColor.setFill()
            outerPath.fill()

            // Inner recessed Hinoki pegboard
            let inset: CGFloat = 10
            let innerRect = rect.insetBy(dx: inset, dy: inset)
            let innerPath = UIBezierPath(roundedRect: innerRect, cornerRadius: outerRadius - 7)

            cg.saveGState()
            innerPath.addClip()

            let colors = [bgTop.cgColor, bgBottom.cgColor] as CFArray
            if let grad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 1]) {
                cg.drawLinearGradient(
                    grad,
                    start: CGPoint(x: 0, y: innerRect.minY),
                    end: CGPoint(x: 0, y: innerRect.maxY),
                    options: []
                )
            }

            // Vertical Hinoki wood grain slats & organic fibers
            let slatCount = 6
            let slatWidth = innerRect.width / CGFloat(slatCount)
            for idx in 1..<slatCount {
                let sx = innerRect.minX + CGFloat(idx) * slatWidth
                cg.setStrokeColor(slatColor.cgColor)
                cg.setLineWidth(1.0)
                cg.move(to: CGPoint(x: sx, y: innerRect.minY))
                cg.addLine(to: CGPoint(x: sx, y: innerRect.maxY))
                cg.strokePath()
            }

            // Subtle organic vertical grain streaks
            for g in 0..<42 {
                let frac = CGFloat(g) / 42.0
                let x = innerRect.minX + frac * innerRect.width + sin(CGFloat(g) * 1.7) * 3.0
                cg.setStrokeColor(slatColor.withAlphaComponent(0.08).cgColor)
                cg.setLineWidth(CGFloat(1 + (g % 3)) * 0.65)
                cg.move(to: CGPoint(x: x, y: innerRect.minY))
                cg.addQuadCurve(
                    to: CGPoint(x: x + sin(CGFloat(g)) * 4, y: innerRect.maxY),
                    control: CGPoint(x: x - cos(CGFloat(g)) * 6, y: innerRect.midY)
                )
                cg.strokePath()
            }

            // Soft recessed top & side shadow
            cg.setStrokeColor(UIColor.black.withAlphaComponent(0.18).cgColor)
            cg.setLineWidth(6.0)
            cg.addPath(innerPath.cgPath)
            cg.strokePath()

            cg.restoreGState()

            // Crisp inner hairline bevel
            UIColor.white.withAlphaComponent(theme == .midnightUrushi ? 0.10 : 0.25).setStroke()
            innerPath.lineWidth = 1.0
            innerPath.stroke()

            // Traditional Japanese brass corner joinery rivets
            let corners = [
                CGPoint(x: 20, y: 20),
                CGPoint(x: size.width - 20, y: 20),
                CGPoint(x: 20, y: size.height - 20),
                CGPoint(x: size.width - 20, y: size.height - 20)
            ]
            for pt in corners {
                let r: CGFloat = 3.2
                let rivet = CGRect(x: pt.x - r, y: pt.y - r, width: r * 2, height: r * 2)
                brassColor.withAlphaComponent(0.75).setFill()
                UIBezierPath(ovalIn: rivet).fill()
            }
        }

        let tex = SKTexture(image: image)
        boardCache[theme] = tex
        return tex
    }

    // MARK: - Plank Texture (Bar / Plate / L-Bracket / T-Bar)

    func plankTexture(for spec: PlankSpec) -> (texture: SKTexture, anchorOffset: CGPoint) {
        // Compute tight bounding box covering all local rects + padding for shadow/bevel
        var minX = CGFloat.greatestFiniteMagnitude
        var maxX = -CGFloat.greatestFiniteMagnitude
        var minY = CGFloat.greatestFiniteMagnitude
        var maxY = -CGFloat.greatestFiniteMagnitude

        for r in spec.rects {
            minX = min(minX, CGFloat(r.x - r.width / 2.0))
            maxX = max(maxX, CGFloat(r.x + r.width / 2.0))
            minY = min(minY, CGFloat(r.y - r.height / 2.0))
            maxY = max(maxY, CGFloat(r.y + r.height / 2.0))
        }

        let pad: CGFloat = 8.0
        let texW = (maxX - minX) + pad * 2.0
        let texH = (maxY - minY) + pad * 2.0
        let originInUIKit = CGPoint(x: -minX + pad, y: maxY + pad) // maps local (0,0) -> UIKit coords (Y flipped)

        // Anchor point in SpriteKit normalized texture coords so SpriteNode origin == physics COM (0,0)
        let anchorX = (-minX + pad) / texW
        let anchorY = (-minY + pad) / texH

        let pal = palette(for: spec.material)
        let format = UIGraphicsImageRendererFormat()
        format.scale = 3.0
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: texW, height: texH), format: format)

        let image = renderer.image { ctx in
            let cg = ctx.cgContext

            func toUI(_ lx: CGFloat, _ ly: CGFloat) -> CGPoint {
                CGPoint(x: originInUIKit.x + lx, y: originInUIKit.y - ly)
            }

            // Build combined rounded union path for all component rectangles
            let unionPath = UIBezierPath()
            var uiRects: [CGRect] = []
            for r in spec.rects {
                let center = toUI(CGFloat(r.x), CGFloat(r.y))
                let rect = CGRect(
                    x: center.x - CGFloat(r.width) / 2.0,
                    y: center.y - CGFloat(r.height) / 2.0,
                    width: CGFloat(r.width),
                    height: CGFloat(r.height)
                )
                uiRects.append(rect)
                let radius = min(CGFloat(r.width), CGFloat(r.height)) * 0.34
                unionPath.append(UIBezierPath(roundedRect: rect, cornerRadius: radius))
            }

            // Soft contact shadow under plank
            cg.saveGState()
            cg.setShadow(offset: CGSize(width: 0, height: 3.5), blur: 5.5, color: UIColor.black.withAlphaComponent(0.28).cgColor)
            pal.baseBottom.setFill()
            unionPath.fill()
            cg.restoreGState()

            // Fill wood/iron gradient clipped to silhouette
            cg.saveGState()
            unionPath.addClip()

            let gradColors = [pal.baseTop.cgColor, pal.baseBottom.cgColor] as CFArray
            if let grad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: gradColors, locations: [0, 1]) {
                cg.drawLinearGradient(
                    grad,
                    start: CGPoint(x: 0, y: pad),
                    end: CGPoint(x: 0, y: texH - pad),
                    options: []
                )
            }

            if spec.material.isMetal {
                // Forged Kurogane hammered iron subtle speckles & brushed sheen
                for i in 0..<26 {
                    let fx = pad + CGFloat((i * 37) % Int(max(1, texW - pad * 2)))
                    let fy = pad + CGFloat((i * 53) % Int(max(1, texH - pad * 2)))
                    let r = CGFloat(2.0 + Double(i % 4))
                    pal.grain.setFill()
                    UIBezierPath(ovalIn: CGRect(x: fx - r, y: fy - r, width: r * 2, height: r * 2)).fill()
                }
                // Diagonal metallic glint band
                cg.setStrokeColor(UIColor.white.withAlphaComponent(0.11).cgColor)
                cg.setLineWidth(14)
                cg.move(to: CGPoint(x: 0, y: texH * 0.25))
                cg.addLine(to: CGPoint(x: texW, y: texH * 0.72))
                cg.strokePath()
            } else {
                // Organic longitudinal wood grain lines
                let lineCount = max(7, Int(texH / 5.5))
                for idx in 0..<lineCount {
                    let y = pad + CGFloat(idx) * (texH - pad * 2) / CGFloat(lineCount)
                    cg.setStrokeColor(pal.grain.cgColor)
                    cg.setLineWidth(idx % 3 == 0 ? 1.25 : 0.75)
                    cg.move(to: CGPoint(x: 0, y: y))
                    cg.addCurve(
                        to: CGPoint(x: texW, y: y + sin(CGFloat(idx) * 1.3) * 2.5),
                        control1: CGPoint(x: texW * 0.33, y: y - 2.2),
                        control2: CGPoint(x: texW * 0.66, y: y + 2.2)
                    )
                    cg.strokePath()
                }
            }

            // Top chamfer highlight strip
            for rect in uiRects {
                let hlRect = CGRect(x: rect.minX + 4, y: rect.minY + 1.5, width: max(2, rect.width - 8), height: 3.0)
                pal.bevelLight.setFill()
                UIBezierPath(roundedRect: hlRect, cornerRadius: 1.5).fill()
            }

            cg.restoreGState()

            // Crisp border outline around each rect
            pal.border.setStroke()
            unionPath.lineWidth = 1.6
            unionPath.stroke()

            // Decorative corner rivets for Kurogane iron plates
            if spec.material.isMetal {
                for rect in uiRects {
                    let inset: CGFloat = 7.5
                    let pts = [
                        CGPoint(x: rect.minX + inset, y: rect.minY + inset),
                        CGPoint(x: rect.maxX - inset, y: rect.minY + inset),
                        CGPoint(x: rect.minX + inset, y: rect.maxY - inset),
                        CGPoint(x: rect.maxX - inset, y: rect.maxY - inset)
                    ]
                    for pt in pts {
                        let farFromHoles = spec.localHoles.allSatisfy { h in
                            let hp = toUI(CGFloat(h.x), CGFloat(h.y))
                            return hypot(hp.x - pt.x, hp.y - pt.y) > 15.0
                        }
                        if farFromHoles {
                            UIColor(white: 0.72, alpha: 0.7).setFill()
                            UIBezierPath(ovalIn: CGRect(x: pt.x - 2.2, y: pt.y - 2.2, width: 4.4, height: 4.4)).fill()
                        }
                    }
                }
            }

            // Cut / draw recessed chamfered bolt holes through the plank!
            for h in spec.localHoles {
                let pt = toUI(CGFloat(h.x), CGFloat(h.y))
                let outerR: CGFloat = 11.5
                let innerR: CGFloat = 8.8

                // Chamfer ring
                UIColor.black.withAlphaComponent(0.32).setFill()
                UIBezierPath(ovalIn: CGRect(x: pt.x - outerR, y: pt.y - outerR, width: outerR * 2, height: outerR * 2)).fill()

                // Cut transparent center hole so underlying board/bolts peek through naturally!
                cg.saveGState()
                cg.setBlendMode(.clear)
                UIBezierPath(ovalIn: CGRect(x: pt.x - innerR, y: pt.y - innerR, width: innerR * 2, height: innerR * 2)).fill()
                cg.restoreGState()

                // Delicate inner rim glint
                UIColor.white.withAlphaComponent(0.26).setStroke()
                let rim = UIBezierPath(ovalIn: CGRect(x: pt.x - innerR - 0.6, y: pt.y - innerR - 0.6, width: (innerR + 0.6) * 2, height: (innerR + 0.6) * 2))
                rim.lineWidth = 1.0
                rim.stroke()
            }
        }

        return (SKTexture(image: image), CGPoint(x: anchorX, y: anchorY))
    }

    // MARK: - Brass Bolts, Sockets, Locks & Frost Crystals

    func brassBoltTexture(selected: Bool) -> SKTexture {
        if selected, let cached = selectedBoltTexture { return cached }
        if !selected, let cached = boltTexture { return cached }

        let size: CGFloat = 38
        let format = UIGraphicsImageRendererFormat()
        format.scale = 3.0
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)

        let image = renderer.image { ctx in
            let cg = ctx.cgContext
            let center = CGPoint(x: size / 2, y: size / 2)
            let radius: CGFloat = 13.5

            if selected {
                // Warm golden halo glow when unscrewed & lifted
                let glowRect = CGRect(x: 1, y: 1, width: size - 2, height: size - 2)
                UIColor(red: 0.96, green: 0.78, blue: 0.34, alpha: 0.34).setFill()
                UIBezierPath(ovalIn: glowRect).fill()
            }

            // Drop shadow
            cg.saveGState()
            cg.setShadow(
                offset: CGSize(width: 0, height: selected ? 4.5 : 2.0),
                blur: selected ? 5.0 : 2.5,
                color: UIColor.black.withAlphaComponent(0.42).cgColor
            )
            UIColor(red: 0.45, green: 0.33, blue: 0.14, alpha: 1).setFill()
            UIBezierPath(ovalIn: CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2)).fill()
            cg.restoreGState()

            // Brushed antique brass radial gradient
            let boltRect = CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2)
            let boltPath = UIBezierPath(ovalIn: boltRect)
            cg.saveGState()
            boltPath.addClip()

            let topCol = selected
                ? UIColor(red: 1.0, green: 0.90, blue: 0.56, alpha: 1).cgColor
                : UIColor(red: 0.95, green: 0.82, blue: 0.48, alpha: 1).cgColor
            let midCol = UIColor(red: 0.79, green: 0.61, blue: 0.27, alpha: 1).cgColor
            let botCol = UIColor(red: 0.52, green: 0.37, blue: 0.14, alpha: 1).cgColor
            if let grad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [topCol, midCol, botCol] as CFArray, locations: [0.0, 0.55, 1.0]) {
                cg.drawRadialGradient(
                    grad,
                    startCenter: CGPoint(x: center.x - 4, y: center.y - 4),
                    startRadius: 1,
                    endCenter: center,
                    endRadius: radius + 1,
                    options: []
                )
            }
            cg.restoreGState()

            // Outer chamfered brass rim
            UIColor(red: 0.36, green: 0.25, blue: 0.09, alpha: 0.95).setStroke()
            boltPath.lineWidth = 1.4
            boltPath.stroke()

            // Inner ring detail
            let innerRim = UIBezierPath(ovalIn: boltRect.insetBy(dx: 3.0, dy: 3.0))
            UIColor(white: 1.0, alpha: 0.30).setStroke()
            innerRim.lineWidth = 0.9
            innerRim.stroke()

            // Cross Phillips driver recess
            let slotLen: CGFloat = 11.0
            let slotThick: CGFloat = 2.8
            let hSlot = UIBezierPath(roundedRect: CGRect(x: center.x - slotLen / 2, y: center.y - slotThick / 2, width: slotLen, height: slotThick), cornerRadius: 1.2)
            let vSlot = UIBezierPath(roundedRect: CGRect(x: center.x - slotThick / 2, y: center.y - slotLen / 2, width: slotThick, height: slotLen), cornerRadius: 1.2)
            UIColor(red: 0.28, green: 0.19, blue: 0.07, alpha: 0.90).setFill()
            hSlot.fill()
            vSlot.fill()
        }

        let tex = SKTexture(image: image)
        if selected { selectedBoltTexture = tex } else { boltTexture = tex }
        return tex
    }

    func boardHoleTexture() -> SKTexture {
        if let cached = emptyHoleTexture { return cached }
        let size: CGFloat = 32
        let format = UIGraphicsImageRendererFormat()
        format.scale = 3.0
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)

        let image = renderer.image { ctx in
            let cg = ctx.cgContext
            let center = CGPoint(x: size / 2, y: size / 2)
            let r: CGFloat = 11.2
            let rect = CGRect(x: center.x - r, y: center.y - r, width: r * 2, height: r * 2)

            // Recessed dark wooden socket
            UIColor(red: 0.16, green: 0.11, blue: 0.07, alpha: 0.88).setFill()
            UIBezierPath(ovalIn: rect).fill()

            // Subtle concentric screw thread rings inside socket
            for dr in [2.5, 5.2, 7.8] as [CGFloat] {
                let ring = UIBezierPath(ovalIn: rect.insetBy(dx: dr, dy: dr))
                UIColor(red: 0.42, green: 0.30, blue: 0.19, alpha: 0.40).setStroke()
                ring.lineWidth = 0.9
                ring.stroke()
            }

            // Bottom rim catchlight
            cg.setStrokeColor(UIColor.white.withAlphaComponent(0.28).cgColor)
            cg.setLineWidth(1.2)
            cg.addArc(center: center, radius: r + 0.6, startAngle: 0.2, endAngle: .pi - 0.2, clockwise: false)
            cg.strokePath()
        }

        let tex = SKTexture(image: image)
        emptyHoleTexture = tex
        return tex
    }

    func openHoleRingTexture() -> SKTexture {
        if let cached = openHighlightTexture { return cached }
        let size: CGFloat = 40
        let format = UIGraphicsImageRendererFormat()
        format.scale = 3.0
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)

        let image = renderer.image { _ in
            let rect = CGRect(x: 4, y: 4, width: size - 8, height: size - 8)
            UIColor(red: 0.93, green: 0.72, blue: 0.24, alpha: 0.22).setFill()
            UIBezierPath(ovalIn: rect).fill()
            UIColor(red: 0.88, green: 0.64, blue: 0.16, alpha: 0.95).setStroke()
            let stroke = UIBezierPath(ovalIn: rect)
            stroke.lineWidth = 2.4
            stroke.stroke()
        }

        let tex = SKTexture(image: image)
        openHighlightTexture = tex
        return tex
    }

    func lockedSocketTexture() -> SKTexture {
        if let cached = lockedHoleTexture { return cached }
        let size: CGFloat = 34
        let format = UIGraphicsImageRendererFormat()
        format.scale = 3.0
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)

        let image = renderer.image { _ in
            let center = CGPoint(x: size / 2, y: size / 2)
            let r: CGFloat = 13.0
            let plate = CGRect(x: center.x - r, y: center.y - r, width: r * 2, height: r * 2)

            // Antique bronze lock plate
            UIColor(red: 0.56, green: 0.42, blue: 0.18, alpha: 1).setFill()
            UIBezierPath(ovalIn: plate).fill()
            UIColor(red: 0.88, green: 0.72, blue: 0.36, alpha: 1).setStroke()
            let border = UIBezierPath(ovalIn: plate.insetBy(dx: 1.5, dy: 1.5))
            border.lineWidth = 1.6
            border.stroke()

            // Keyhole silhouette in center
            UIColor(red: 0.14, green: 0.10, blue: 0.06, alpha: 1).setFill()
            UIBezierPath(ovalIn: CGRect(x: center.x - 3.3, y: center.y - 5.5, width: 6.6, height: 6.6)).fill()
            let stem = UIBezierPath()
            stem.move(to: CGPoint(x: center.x - 1.8, y: center.y - 0.5))
            stem.addLine(to: CGPoint(x: center.x + 1.8, y: center.y - 0.5))
            stem.addLine(to: CGPoint(x: center.x + 2.8, y: center.y + 6.5))
            stem.addLine(to: CGPoint(x: center.x - 2.8, y: center.y + 6.5))
            stem.close()
            stem.fill()
        }

        let tex = SKTexture(image: image)
        lockedHoleTexture = tex
        return tex
    }

    func frostCapTextureImage() -> SKTexture {
        if let cached = frostCapTexture { return cached }
        let size: CGFloat = 38
        let format = UIGraphicsImageRendererFormat()
        format.scale = 3.0
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)

        let image = renderer.image { _ in
            let center = CGPoint(x: size / 2, y: size / 2)
            let r: CGFloat = 15.5
            let hex = UIBezierPath()
            for i in 0..<6 {
                let angle = CGFloat(i) * (.pi / 3.0) - .pi / 6.0
                let pt = CGPoint(x: center.x + cos(angle) * r, y: center.y + sin(angle) * r)
                if i == 0 { hex.move(to: pt) } else { hex.addLine(to: pt) }
            }
            hex.close()

            UIColor(red: 0.72, green: 0.90, blue: 0.99, alpha: 0.74).setFill()
            hex.fill()
            UIColor(white: 1.0, alpha: 0.92).setStroke()
            hex.lineWidth = 1.8
            hex.stroke()

            // Inner crystalline facet lines
            for i in 0..<3 {
                let a = CGFloat(i) * (.pi / 3.0) - .pi / 6.0
                let line = UIBezierPath()
                line.move(to: CGPoint(x: center.x + cos(a) * (r - 2), y: center.y + sin(a) * (r - 2)))
                line.addLine(to: CGPoint(x: center.x - cos(a) * (r - 2), y: center.y - sin(a) * (r - 2)))
                UIColor.white.withAlphaComponent(0.45).setStroke()
                line.lineWidth = 1.0
                line.stroke()
            }
        }

        let tex = SKTexture(image: image)
        frostCapTexture = tex
        return tex
    }

    func brassKeyMedallionTexture() -> SKTexture {
        if let cached = keyIconTexture { return cached }
        let size: CGFloat = 28
        let format = UIGraphicsImageRendererFormat()
        format.scale = 3.0
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)

        let image = renderer.image { _ in
            let center = CGPoint(x: size / 2, y: size / 2)
            // Warm gold lacquer medallion disc
            UIColor(red: 0.25, green: 0.16, blue: 0.08, alpha: 0.78).setFill()
            UIBezierPath(ovalIn: CGRect(x: 2, y: 2, width: size - 4, height: size - 4)).fill()
            UIColor(red: 0.97, green: 0.80, blue: 0.34, alpha: 1).setStroke()
            let ring = UIBezierPath(ovalIn: CGRect(x: 2.5, y: 2.5, width: size - 5, height: size - 5))
            ring.lineWidth = 1.6
            ring.stroke()

            // Crisp miniature key icon
            let gold = UIColor(red: 1.0, green: 0.87, blue: 0.44, alpha: 1)
            gold.setStroke()
            gold.setFill()
            let bow = UIBezierPath(ovalIn: CGRect(x: center.x - 7.5, y: center.y - 3.8, width: 7.2, height: 7.2))
            bow.lineWidth = 2.0
            bow.stroke()

            let shaft = UIBezierPath()
            shaft.move(to: CGPoint(x: center.x - 0.3, y: center.y))
            shaft.addLine(to: CGPoint(x: center.x + 8.0, y: center.y))
            shaft.move(to: CGPoint(x: center.x + 4.5, y: center.y))
            shaft.addLine(to: CGPoint(x: center.x + 4.5, y: center.y + 3.6))
            shaft.move(to: CGPoint(x: center.x + 7.5, y: center.y))
            shaft.addLine(to: CGPoint(x: center.x + 7.5, y: center.y + 3.6))
            shaft.lineWidth = 2.0
            shaft.lineCapStyle = .round
            shaft.stroke()
        }

        let tex = SKTexture(image: image)
        keyIconTexture = tex
        return tex
    }
}
