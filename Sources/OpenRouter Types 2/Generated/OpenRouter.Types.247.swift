public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolPrice: Hashable, Sendable, JSON.Coded {
        public var maxUnitsPerCall: Int64
        public var price: String
        public var unit: String
        public var mode: String?

        public init(maxUnitsPerCall: Int64, price: String, unit: String, mode: String? = nil) {
            self.maxUnitsPerCall = maxUnitsPerCall
            self.price = price
            self.unit = unit
            self.mode = mode
        }
    }
}
