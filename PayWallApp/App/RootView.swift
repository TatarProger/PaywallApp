//
//  RootView.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

import SwiftUI
// MARK: - Root View

struct RootView: View {
    @EnvironmentObject var session: SessionViewModel

    var body: some View {
        switch session.rootState {
        case .onboarding:
            OnboardingView(viewModel: OnboardingViewModel(session: session))
        case .paywall:
            PaywallView(viewModel: PaywallViewModel(session: session))
        case .main:
            MainContentView(viewModel: MainViewModel())
        }
    }
}
