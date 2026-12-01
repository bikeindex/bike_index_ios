//
//  Haptics.swift
//  BikeIndex
//
//  Created by Jack on 12/1/26.
//

import UIKit

@MainActor
enum Haptics {

    private static let notification: UINotificationFeedbackGenerator = .init()
    private static let selection: UISelectionFeedbackGenerator = .init()
    private static let impactLight: UIImpactFeedbackGenerator = .init(style: .light)
    private static let impactMedium: UIImpactFeedbackGenerator = .init(style: .medium)
    private static let impactHeavy: UIImpactFeedbackGenerator = .init(style: .heavy)

    // MARK: - Notification Haptics

    /// Success notification — light, positive confirmation
    static func success() {
        notification.notificationOccurred(.success)
    }

    /// Error notification — strong, attention-grabbing feedback
    static func error() {
        notification.notificationOccurred(.error)
    }

    /// Warning notification — moderate feedback, less severe than error
    static func warning() {
        notification.notificationOccurred(.warning)
    }

    // MARK: - Selection Haptics

    /// Subtle tick to confirm a selection change (e.g. picker option)
    static func selectionChanged() {
        selection.selectionChanged()
    }

    // MARK: - Impact Haptics

    /// Light impact for button taps
    static func light() {
        impactLight.impactOccurred()
    }

    /// Medium impact for more pronounced taps
    static func medium() {
        impactMedium.impactOccurred()
    }

    /// Heavy impact for strong confirmation
    static func heavy() {
        impactHeavy.impactOccurred()
    }
}
