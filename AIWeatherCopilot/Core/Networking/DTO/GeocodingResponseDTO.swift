//
//  GeocodingResponseDTO.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 01.12.2026.
//

import Foundation

/// Ответ геокодинга Open-Meteo на поиск города по названию.
struct GeocodingResponseDTO: Decodable, Sendable {
    /// Найденные места. Если ничего не нашлось, сервер не присылает поле вовсе, поэтому optional.
    let results: [PlaceDTO]?

    struct PlaceDTO: Decodable, Sendable {
        /// Название места на языке из параметра language.
        let name: String
        /// Широта в градусах.
        let latitude: Double
        /// Долгота в градусах.
        let longitude: Double
    }
}
