import SwiftUI
import Foundation

/// The "breathing" waveform behind the now-playing screen — a decorative
/// bar chart that drifts with a soft sine breathing motion per bar,
/// freezing in place when playback is paused (mirrors the prototype's
/// `suWave` keyframe + `animation-play-state`).
struct WaveformView: View {
    var progress: Double
    var playing: Bool
    var height: CGFloat = 96

    private let bars = Catalog.waveformBarHeights

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30, paused: !playing)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            HStack(alignment: .bottom, spacing: 3) {
                ForEach(bars.indices, id: \.self) { i in
                    let delay = Double(i % 7) * 0.31
                    let dur = 2.6 + Double(i % 5) * 0.6
                    let phase = (t - delay) / dur * 2 * .pi
                    let scale = 1.0 + 0.22 * sin(phase)
                    let lit = Double(i) / Double(bars.count) <= progress

                    Capsule()
                        .fill(lit ? SU.cream100 : SU.cream100.opacity(0.26))
                        .frame(width: 3, height: bars[i])
                        .scaleEffect(y: scale, anchor: .bottom)
                }
            }
            .frame(height: height, alignment: .bottom)
            .opacity(0.95)
        }
    }
}
