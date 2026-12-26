public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultimodalMedia: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: String?

        public init(data: String, format: String? = nil) {
            self.data = data
            self.format = format
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PercentileStats: Hashable, Sendable, JSON.Coded {
        public var p50: Double
        public var p75: Double
        public var p90: Double
        public var p99: Double

        public init(p50: Double, p75: Double, p90: Double, p99: Double) {
            self.p50 = p50
            self.p75 = p75
            self.p90 = p90
            self.p99 = p99
        }
    }
}
