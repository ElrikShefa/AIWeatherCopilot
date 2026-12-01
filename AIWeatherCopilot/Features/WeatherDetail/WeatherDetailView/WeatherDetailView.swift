//
//  WeatherDetailView.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 30.11.2026.
//

import SwiftUI

struct WeatherDetailView: View {
    /// Город, для которого показываем погоду.
    let city: CityModel

    var body: some View {
        Text(city.name)
            .navigationTitle(city.name)
            .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        WeatherDetailView(city: CityModel.mocks[0])
    }
}
