//
//  DI container.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

// MARK: - DI Container

struct AppDIContainer {
    let subscriptionService: SubscriptionService
}

extension AppDIContainer {
    static var `default`: AppDIContainer {
        AppDIContainer(subscriptionService: UserDefaultsSubscriptionService())
    }
}
