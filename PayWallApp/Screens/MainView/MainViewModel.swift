//
//  MainViewModel.swift
//  PayWallApp
//
//  Created by Rishat Zakirov on 01.12.2025.
//
import SwiftUI
// MARK: - Main ViewModel

final class MainViewModel: ObservableObject {
    @Published private(set) var items: [String] = []

    init() {
        self.items = (1...10).map { "Полезный контент №\($0)" }
    }
}
