//
//  CityListView.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 30.11.2026.
//

import SwiftUI

struct CityListView: View {

    @State private var viewModel = CityListViewModel()
    @State private var isAddCityPresented = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.cities) { city in
                    NavigationLink(value: city) {
                        CityRowView(city: city)
                    }
                }
                .onDelete { viewModel.deleteCities(at: $0) }
            }
            .navigationTitle("Мои города")
            .navigationDestination(for: CityModel.self) { city in
                WeatherDetailView(city: city)
            }
            .toolbar {
                Button("Добавить", systemImage: "plus") { isAddCityPresented = true }
            }
            .sheet(isPresented: $isAddCityPresented) {
                AddCityView(onSelect: viewModel.addCity)
            }
        }
    }
}

#Preview {
    CityListView()
}
