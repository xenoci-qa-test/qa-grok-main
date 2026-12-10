public struct Counter: Equatable {
    public private(set) var value: Int
    public let minimum: Int

    public init(value: Int = 0, minimum: Int = 0) {
        self.minimum = minimum
        self.value = max(value, minimum)
    }

    public mutating func increment() { value += 1 }

    public mutating func decrement() {
        if value > minimum { value -= 1 }
    }

    public mutating func reset() { value = minimum }
}
