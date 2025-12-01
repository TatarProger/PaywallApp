//
//  SubscriptionPlan.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

// MARK: - Subscription model

enum SubscriptionPlan: String, Codable, CaseIterable, Identifiable {
    case none
    case monthly
    case yearly

    var id: String { rawValue }

    var title: String {
        switch self {
        case .none: return "Нет"
        case .monthly: return "Месяц"
        case .yearly: return "Год"
        }
    }

    var subtitle: String {
        switch self {
        case .monthly:
            return "₽299 в месяц"
        case .yearly:
            return "₽1 999 в год (-45%)"
        case .none:
            return ""
        }
    }
}
