//
//  BackgroundExtension.swift
//  CamBottomControl
//
//  iOS 17+ compatible background extension
//  Replaces iOS 18+ .backgroundExtensionEffect() modifier
//

import SwiftUI

extension View {
    /// iOS 17-compatible background extension that ignores safe areas
    /// Approximates the iOS 18+ .backgroundExtensionEffect() behavior
    func backgroundExtensionEffect() -> some View {
        self
            .ignoresSafeArea()
    }
}
