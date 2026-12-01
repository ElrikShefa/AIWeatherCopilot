//
//  AddCityViewModel.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 01.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class AddCityViewModel {
    enum State: Equatable {
        case idle
        case loading
        case loaded([CityModel])
        case empty
        case failed
    }

    /// Текст из строки поиска.
    var query = ""
    /// Что показывать на экране. Меняем только внутри модели.
    private(set) var state: State = .idle

    private let client: GeocodingClient

    init(client: GeocodingClient = GeocodingClient()) {
        self.client = client
    }

    /// Ждёт паузу в наборе, потом ищет. Вызывается из .task(id:), отмена приходит снаружи.
    func search() async {
        let trimmed = query.trimmingCharacters(in: .whitespaces)
        guard trimmed.count >= 2 else {
            state = .idle
            return
        }

        do {
            try await Task.sleep(for: .milliseconds(400))
            state = .loading
            let cities = try await client.searchCities(query: trimmed)
            state = cities.isEmpty ? .empty : .loaded(cities)
        } catch {
            // Отмена не ошибка: пользователь уже набрал дальше, результат нужен другому запросу.
            guard !Task.isCancelled else { return }
            state = .failed
        }
    }
}
