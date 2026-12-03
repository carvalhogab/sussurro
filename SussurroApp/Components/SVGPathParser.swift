import SwiftUI
import Foundation

/// Minimal absolute-only SVG path parser (M / L / C / Z), enough to reproduce
/// the brand's Wordmark geometry, which the design system ships as raw
/// path data extracted from vector artwork (see Wordmark.jsx in the
/// design system bundle — no font, the logotype is drawn).
enum SVGPathParser {
    private static let commandSet = CharacterSet(charactersIn: "MLCZ")

    static func parse(_ d: String) -> Path {
        var path = Path()
        let scanner = Scanner(string: d)
        scanner.charactersToBeSkipped = CharacterSet(charactersIn: " \n\t,")

        var current: Character = " "
        var startPoint = CGPoint.zero

        func readNumber() -> CGFloat? {
            scanner.scanDouble().map { CGFloat($0) }
        }

        // Consumes exactly the next command letter if there is one (e.g. the
        // "M" in "...ZM123 45..." — two subpaths glued together with no
        // separator between the closing Z and the next M). Otherwise leaves
        // the scanner untouched so `current` keeps repeating implicitly
        // (SVG's "bare coordinate pairs repeat the last command" rule).
        func consumeCommandIfPresent() {
            let indexBefore = scanner.currentIndex
            guard let ch = scanner.scanCharacter() else { return }
            if let scalar = ch.unicodeScalars.first, commandSet.contains(scalar) {
                current = ch
            } else {
                scanner.currentIndex = indexBefore
            }
        }

        while !scanner.isAtEnd {
            consumeCommandIfPresent()
            switch current {
            case "M":
                guard let x = readNumber(), let y = readNumber() else { return path }
                startPoint = CGPoint(x: x, y: y)
                path.move(to: startPoint)
                current = "L" // subsequent bare coordinate pairs are implicit linetos
            case "L":
                guard let x = readNumber(), let y = readNumber() else { return path }
                path.addLine(to: CGPoint(x: x, y: y))
            case "C":
                guard let x1 = readNumber(), let y1 = readNumber(),
                      let x2 = readNumber(), let y2 = readNumber(),
                      let x = readNumber(), let y = readNumber() else { return path }
                path.addCurve(
                    to: CGPoint(x: x, y: y),
                    control1: CGPoint(x: x1, y: y1),
                    control2: CGPoint(x: x2, y: y2)
                )
            case "Z":
                path.closeSubpath()
            default:
                return path
            }
        }
        return path
    }
}
