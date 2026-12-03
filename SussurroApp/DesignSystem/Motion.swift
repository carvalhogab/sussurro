import SwiftUI

// tokens/motion.css — "Nothing bounces. Everything breathes: long, soft, cross-fading."
enum SUMotion {
    static let easeWhisper = Animation.timingCurve(0.22, 0.61, 0.36, 1, duration: 0.28)
    static let instant = Animation.timingCurve(0.22, 0.61, 0.36, 1, duration: 0.09)
    static let fast = Animation.timingCurve(0.22, 0.61, 0.36, 1, duration: 0.18)
    static let base = Animation.timingCurve(0.22, 0.61, 0.36, 1, duration: 0.28)
    static let slow = Animation.timingCurve(0.22, 0.61, 0.36, 1, duration: 0.52)
    static let ambient = Animation.timingCurve(0.22, 0.61, 0.36, 1, duration: 1.4)
    static let pressScale: CGFloat = 0.985
}
