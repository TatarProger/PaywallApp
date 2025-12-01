//
//  OnboardingViewModel.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

import SwiftUI
// MARK: - Onboarding View State

enum OnboardingViewState {
    case idle
}

// MARK: - Onboarding ViewModel

final class OnboardingViewModel: ObservableObject {
    @Published private(set) var state: OnboardingViewState = .idle

    private let session: SessionViewModel

    init(session: SessionViewModel) {
        self.session = session
    }

    func didTapContinue() {
        session.completeOnboarding()
    }
}
