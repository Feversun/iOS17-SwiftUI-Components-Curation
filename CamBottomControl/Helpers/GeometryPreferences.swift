//
//  GeometryPreferences.swift
//  CamBottomControl
//
//  iOS 17+ compatible geometry tracking using PreferenceKey
//  Replaces iOS 18+ .onGeometryChange API
//

import SwiftUI

/// Preference key to track multiple view sizes by their ID
struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: [Int: CGSize] = [:]
    
    static func reduce(value: inout [Int: CGSize], nextValue: () -> [Int: CGSize]) {
        value.merge(nextValue(), uniquingKeysWith: { $1 })
    }
}

/// View modifier to report a view's size using PreferenceKey
struct SizeReporter: ViewModifier {
    let id: Int
    
    func body(content: Content) -> some View {
        content
            .background(
                GeometryReader { proxy in
                    Color.clear
                        .preference(
                            key: SizePreferenceKey.self,
                            value: [id: proxy.size]
                        )
                }
            )
    }
}

extension View {
    /// Reports this view's size for a given ID via PreferenceKey
    /// - Parameter id: Unique identifier for this view's size
    /// - Returns: Modified view that reports its size
    func reportSize(id: Int) -> some View {
        modifier(SizeReporter(id: id))
    }
}
