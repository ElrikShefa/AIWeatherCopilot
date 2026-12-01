//
//  CityListViewModel.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 30.11.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class CityListViewModel {
    /// Отслеживаемые города в порядке добавления. Менять можно только через методы модели.
    private(set) var cities: [CityModel] = CityModel.mocks

    /// Удаляет города по индексам, которые приходят из жеста удаления в List.
    func deleteCities(at offsets: IndexSet) {
        for index in offsets.sorted(by: >) {
            cities.remove(at: index)
        }
    }
    
    /// Добавляет город в конец списка.
    func addCity(_ city: CityModel) {
        cities.append(city)
    }
}
