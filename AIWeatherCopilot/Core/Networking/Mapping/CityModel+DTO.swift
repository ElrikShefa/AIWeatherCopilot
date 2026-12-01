//
//  CityModel+DTO.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 01.12.2026.
//

import Foundation

extension CityModel {
    /// Создаёт город из ответа геокодинга. Локальный id генерируем сами, сервер его не знает.
    init(dto: GeocodingResponseDTO.PlaceDTO) {
        self.init(
            id: UUID(),
            name: dto.name,
            latitude: dto.latitude,
            longitude: dto.longitude
        )
    }
}
