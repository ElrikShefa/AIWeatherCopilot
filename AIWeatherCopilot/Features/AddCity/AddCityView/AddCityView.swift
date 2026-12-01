//
//  AddCityView.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 01.12.2026.
//

import SwiftUI

struct AddCityView: View {
    @State private var viewModel = AddCityViewModel()
    @Environment(\.dismiss) private var dismiss

    /// Вызывается, когда пользователь выбрал город из результатов.
    let onSelect: (CityModel) -> Void

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Новый город")
                .navigationBarTitleDisplayMode(.inline)
                .searchable(text: $viewModel.query, prompt: "Название города")
                .task(id: viewModel.query) { await viewModel.search() }
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Закрыть") { dismiss() }
                    }
                }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle:
            ContentUnavailableView("Найдите город", systemImage: "magnifyingglass")
        case .loading:
            ProgressView()
        case .empty:
            ContentUnavailableView.search(text: viewModel.query)
        case .failed:
            ContentUnavailableView("Не удалось загрузить", systemImage: "wifi.slash")
        case .loaded(let cities):
            List(cities) { city in
                Button(city.name) {
                    onSelect(city)
                    dismiss()
                }
            }
        }
    }
}
