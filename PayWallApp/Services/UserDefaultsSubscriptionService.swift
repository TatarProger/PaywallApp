//
//  Untitled.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

import Foundation

// MARK: - Subscription service protocol

protocol SubscriptionService {
    func currentSubscription() -> SubscriptionPlan
    func purchase(plan: SubscriptionPlan)
}

// MARK: - UserDefaults subscription service

final class UserDefaultsSubscriptionService: SubscriptionService {
    private let key = "subscription_plan"
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func currentSubscription() -> SubscriptionPlan {
        guard let raw = defaults.string(forKey: key),
              let plan = SubscriptionPlan(rawValue: raw) else {
            return .none
        }
        return plan
    }

    func purchase(plan: SubscriptionPlan) {
        defaults.set(plan.rawValue, forKey: key)
    }
}
