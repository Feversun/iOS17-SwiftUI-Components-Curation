//
//  GlassEffect.swift
//  CamBottomControl
//
//  iOS 17+ compatible glass effect
//  Replaces iOS 18+ .glassEffect() modifier
//

import SwiftUI

extension View {
    /// iOS 17-compatible glass effect using ultraThinMaterial
    /// Approximates the iOS 18+ .glassEffect() appearance
    func glassEffect() -> some View {
        self
            .background(.ultraThinMaterial)
            .overlay {
                // Specular highlight for glassy appearance
                RoundedRectangle(cornerRadius: 22.5, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(0.25),
                                Color.white.opacity(0.08),
                                Color.white.opacity(0.02)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .allowsHitTesting(false)
                    .blendMode(.overlay)
            }
            .overlay {
                // Subtle border for definition
                RoundedRectangle(cornerRadius: 22.5, style: .continuous)
                    .strokeBorder(.white.opacity(0.2), lineWidth: 0.5)
                    .blendMode(.overlay)
            }
            .clipShape(RoundedRectangle(cornerRadius: 22.5, style: .continuous))
            .shadow(color: Color.black.opacity(0.12), radius: 10, x: 0, y: 4)
    }
}
