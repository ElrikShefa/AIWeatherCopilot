//
//  CityModel+Mock.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 30.11.2026.
//

import Foundation

extension CityModel {
    /// Временные данные для разработки экрана. Уберём, когда появится хранилище.
    static let mocks: [CityModel] = [
        CityModel(id: UUID(), name: "Краснодар", latitude: 45.0355, longitude: 38.9753),
        CityModel(id: UUID(), name: "Тбилиси", latitude: 41.7151, longitude: 44.8271),
        CityModel(id: UUID(), name: "Белград", latitude: 44.7866, longitude: 20.4489)
    ]
}
