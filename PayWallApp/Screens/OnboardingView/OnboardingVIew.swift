//
//  OnboardingVIew.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

import SwiftUI


// MARK: - Onboarding View

struct OnboardingView: View {
    @ObservedObject var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            VStack(spacing: 16) {
                Text("Добро пожаловать 👋")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)

                Text("Это простое тестовое приложение с онбордингом, paywall и экраном с контентом.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 24)

            Spacer()

            Button(action: {
                viewModel.didTapContinue()
            }) {
                Text("Продолжить")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
    }
}
