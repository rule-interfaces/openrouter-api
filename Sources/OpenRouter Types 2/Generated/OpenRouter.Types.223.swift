public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangeCapability: Hashable, Sendable, JSON.Coded {
        public var max: Double
        public var min: Double
        public let type: OpenRouter.RangeCapability.TypeValue
        public var maxEdge: Int64?
        public var maxPixels: Int64?
        public var minEdge: Int64?

        public init(max: Double, min: Double, maxEdge: Int64? = nil, maxPixels: Int64? = nil, minEdge: Int64? = nil) {
            self.max = max
            self.min = min
            self.maxEdge = maxEdge
            self.maxPixels = maxPixels
            self.minEdge = minEdge
            self.type = .range
        }

        private init(max: Double, min: Double, type: OpenRouter.RangeCapability.TypeValue, maxEdge: Int64?, maxPixels: Int64?, minEdge: Int64?) {
            self.max = max
            self.min = min
            self.type = type
            self.maxEdge = maxEdge
            self.maxPixels = maxPixels
            self.minEdge = minEdge
        }
    }
}

extension OpenRouter.RangeCapability.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.RangeCapability {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case range
    }
}
