public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGeneration: Hashable, Sendable, JSON.Coded {
        public var latency: OpenRouter.ImageGeneration.Latency
        public var throughput: OpenRouter.ImageGeneration.Throughput
        public var requestCount: Int64?

        public init(latency: OpenRouter.ImageGeneration.Latency, throughput: OpenRouter.ImageGeneration.Throughput, requestCount: Int64? = nil) {
            self.latency = latency
            self.throughput = throughput
            self.requestCount = requestCount
        }
    }
}

extension OpenRouter.ImageGeneration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Latency: Hashable, Sendable, JSON.Coded {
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

extension OpenRouter.ImageGeneration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Throughput: Hashable, Sendable, JSON.Coded {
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
