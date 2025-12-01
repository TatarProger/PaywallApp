//
//  PaywallViewModel.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//
import Foundation
import Combine

// MARK: - Paywall View State

enum PaywallViewState: Equatable {
    case idle
    case purchasing
    case success
    case error(String)
}

// MARK: - Paywall ViewModel

final class PaywallViewModel: ObservableObject {
    @Published var selectedPlan: SubscriptionPlan = .yearly
    @Published private(set) var state: PaywallViewState = .idle

    private let session: SessionViewModel

    init(session: SessionViewModel) {
        self.session = session
    }

    func select(plan: SubscriptionPlan) {
        selectedPlan = plan
    }

    func buy() {
        guard selectedPlan != .none else {
            state = .error("Выберите тариф")
            return
        }

        state = .purchasing

        // Эмуляция покупки (без реального биллинга)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self = self else { return }
            self.state = .success
            self.session.completePurchase(plan: self.selectedPlan)
        }
    }
}
