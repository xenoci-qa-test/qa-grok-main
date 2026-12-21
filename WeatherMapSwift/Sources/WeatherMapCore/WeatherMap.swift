import Foundation
#if canImport(SwiftUI)
import SwiftUI
#endif

public struct CityWeather: Identifiable, Equatable, Sendable {
    public let id: String
    public let name: String
    public let tempC: Double
    public let rainChance: Int
    public init(id: String, name: String, tempC: Double, rainChance: Int) {
        self.id = id; self.name = name; self.tempC = tempC; self.rainChance = rainChance
    }
}

public enum WeatherMapStore {
    public static func normalize(_ raw: String) -> String {
        raw.replacingOccurrences(of: "\u{200B}", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .precomposedStringWithCanonicalMapping
    }
    public static func search(cities: [CityWeather], query: String) -> [CityWeather] {
        let q = normalize(query).lowercased()
        let ordered = cities.sorted { $0.rainChance != $1.rainChance ? $0.rainChance > $1.rainChance : $0.id < $1.id }
        guard !q.isEmpty else { return ordered }
        return ordered.filter { normalize($0.name).lowercased().contains(q) }
    }
}

#if canImport(SwiftUI)
public struct WeatherMapView: View {
    public let cities: [CityWeather]
    public init(cities: [CityWeather]) { self.cities = cities }
    public var body: some View {
        VStack(alignment: .leading) {
            ForEach(WeatherMapStore.search(cities: cities, query: "")) { c in
                Text("\(c.name) \(Int(c.tempC.rounded()))C \(c.rainChance)%")
            }
        }
    }
}
#endif
