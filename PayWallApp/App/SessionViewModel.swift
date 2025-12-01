//
//  SessionViewModel.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

import SwiftUI
// MARK: - Root view state

enum RootViewState {
    case onboarding
    case paywall
    case main
}

// MARK: - Session ViewModel

final class SessionViewModel: ObservableObject {
    @Published private(set) var rootState: RootViewState = .onboarding
    @Published private(set) var activeSubscription: SubscriptionPlan = .none

    private let subscriptionService: SubscriptionService

    init(subscriptionService: SubscriptionService) {
        self.subscriptionService = subscriptionService

        let current = subscriptionService.currentSubscription()
        self.activeSubscription = current
        self.rootState = current == .none ? .onboarding : .main
    }

    func completeOnboarding() {
        rootState = .paywall
    }

    func completePurchase(plan: SubscriptionPlan) {
        subscriptionService.purchase(plan: plan)
        activeSubscription = plan
        rootState = .main
    }

    /// Для теста: сброс подписки
    func resetSubscription() {
        subscriptionService.purchase(plan: .none)
        activeSubscription = .none
        rootState = .onboarding
    }
}
