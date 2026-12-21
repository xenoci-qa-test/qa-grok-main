import XCTest
@testable import WeatherMapCore

final class WeatherMapTests: XCTestCase {
    private let cities = [
        CityWeather(id: "KR-SEL", name: "서울", tempC: 18.4, rainChance: 60),
        CityWeather(id: "KR-ICN", name: "인천", tempC: 17.1, rainChance: 60),
        CityWeather(id: "KR-PUS", name: "부산", tempC: 21.0, rainChance: 20)
    ]
    func testNormalizeNFDAndZeroWidth() {
        XCTAssertEqual(WeatherMapStore.normalize("\u{1109}\u{1165}\u{110B}\u{116E}\u{11AF}"), "서울")
        XCTAssertEqual(WeatherMapStore.normalize("\u{200B}  \u{200B}"), "")
    }
    func testSortAndSearch() {
        XCTAssertEqual(WeatherMapStore.search(cities: cities, query: "").map(\.id), ["KR-ICN", "KR-SEL", "KR-PUS"])
        XCTAssertEqual(WeatherMapStore.search(cities: cities, query: "\u{200B}\u{1109}\u{1165}\u{110B}\u{116E}\u{11AF}").map(\.id), ["KR-SEL"])
    }
}
