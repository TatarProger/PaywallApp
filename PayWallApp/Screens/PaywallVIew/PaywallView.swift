//
//  PaywallView.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

import SwiftUI

// MARK: - Paywall View

struct PaywallView: View {
    @ObservedObject var viewModel: PaywallViewModel

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            VStack(spacing: 8) {
                Text("Откройте доступ")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("Неограниченный доступ к контенту приложения.")
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 24)

            VStack(spacing: 16) {
                subscriptionOption(plan: .monthly)
                subscriptionOption(plan: .yearly, highlight: true)
            }
            .padding(.horizontal, 24)

            if case let .error(message) = viewModel.state {
                Text(message)
                    .foregroundColor(.red)
                    .font(.caption)
            }

            Button(action: {
                viewModel.buy()
            }) {
                if viewModel.state == .purchasing {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding()
                } else {
                    Text("Продолжить")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
            }
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(14)
            .padding(.horizontal, 24)

            Button(action: {
                // опционально: пропуск paywall
                // Можно оставить пустым или вести на main без подписки
                // viewModel.session.skipPaywall() – при желании.
            }) {
                Text("Позже")
                    .foregroundColor(.secondary)
                    .font(.footnote)
            }
            .padding(.bottom, 16)

            Spacer()
        }
    }

    private func subscriptionOption(plan: SubscriptionPlan, highlight: Bool = false) -> some View {
        let isSelected = viewModel.selectedPlan == plan

        return Button(action: {
            viewModel.select(plan: plan)
        }) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(plan.title)
                        .fontWeight(.semibold)
                    if !plan.subtitle.isEmpty {
                        Text(plan.subtitle)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                if plan == .yearly {
                    Text("Лучшая цена")
                        .font(.caption2)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.yellow.opacity(0.2))
                        .cornerRadius(8)
                }

                Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                    .imageScale(.large)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(isSelected ? Color.blue : Color.gray.opacity(0.25), lineWidth: isSelected ? 2 : 1)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(highlight ? Color.blue.opacity(0.05) : Color.clear)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
