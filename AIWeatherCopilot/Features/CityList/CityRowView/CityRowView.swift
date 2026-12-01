//
//  CityRowView.swift
//  AIWeatherCopilot
//
//  Created by Matvey Chernyshov on 30.11.2026.
//

import Foundation
import SwiftUI

struct CityRowView: View {
    /// Город, который отображает строка.
    let city: CityModel

    var body: some View {
        Text(city.name)
    }
}
