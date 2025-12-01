//
//  PayWallAppApp.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

import SwiftUI
import Combine

// MARK: - App Entry

@main
struct TestPaywallApp: App {
    private let container: AppDIContainer
    @StateObject private var sessionViewModel: SessionViewModel

    init() {
        let container = AppDIContainer.default
        self.container = container
        _sessionViewModel = StateObject(
            wrappedValue: SessionViewModel(subscriptionService: container.subscriptionService)
        )
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(sessionViewModel)
        }
    }
}
