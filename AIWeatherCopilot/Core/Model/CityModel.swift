//
//  CityModel.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 30.11.2026.
//

import Foundation

/// Город, который пользователь добавил в список отслеживаемых.
struct CityModel: Identifiable, Hashable, Codable, Sendable {
    /// Локальный идентификатор для List и навигации. С сервера не приходит.
    let id: UUID
    /// Отображаемое название города.
    let name: String
    /// Широта в градусах (-90...90). Уходит в запрос погоды.
    let latitude: Double
    /// Долгота в градусах (-180...180). Уходит в запрос погоды.
    let longitude: Double
}
