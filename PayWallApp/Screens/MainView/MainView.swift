//
//  MainView.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//

import SwiftUI
// MARK: - Main View

struct MainContentView: View {
    @ObservedObject var viewModel: MainViewModel
    @EnvironmentObject var session: SessionViewModel

    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Ваша подписка")) {
                    Text("Тариф: \(session.activeSubscription.title)")
                        .font(.subheadline)
                }

                Section(header: Text("Контент")) {
                    ForEach(viewModel.items, id: \.self) { item in
                        HStack {
                            Image(systemName: "star.fill")
                            Text(item)
                        }
                    }
                }

                Section {
                    Button("Сбросить подписку (для теста)") {
                        session.resetSubscription()
                    }
                    .foregroundColor(.red)
                }
            }
            .navigationTitle("Главный экран")
        }
    }
}
