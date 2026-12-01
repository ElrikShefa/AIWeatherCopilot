//
//  GeocodingClient.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 01.12.2026.
//

import Foundation

enum GeocodingError: Error {
    /// Не удалось собрать URL запроса.
    case invalidURL
    /// Сервер ответил не 2xx.
    case badResponse
}

struct GeocodingClient: Sendable {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    /// Ищет города по названию. Пустой массив, если ничего не найдено.
    func searchCities(query: String) async throws -> [CityModel] {
        var components = URLComponents(string: "https://geocoding-api.open-meteo.com/v1/search")
        
        components?.queryItems = [
            URLQueryItem(name: "name", value: query),
            URLQueryItem(name: "count", value: "10"),
            URLQueryItem(name: "language", value: "ru"),
            URLQueryItem(name: "format", value: "json")
        ]
        
        guard let url = components?.url else { throw GeocodingError.invalidURL }

        let (data, response) = try await session.data(from: url)

        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw GeocodingError.badResponse
        }

        let dto = try JSONDecoder().decode(GeocodingResponseDTO.self, from: data)
        return (dto.results ?? []).map(CityModel.init(dto:))
    }
}
