public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Realtime: Hashable, Sendable, JSON.Coded {
        public var latency: OpenRouter.Realtime.Latency
        public var throughput: OpenRouter.Realtime.Throughput
        public var requestCount: Int64?

        public init(latency: OpenRouter.Realtime.Latency, throughput: OpenRouter.Realtime.Throughput, requestCount: Int64? = nil) {
            self.latency = latency
            self.throughput = throughput
            self.requestCount = requestCount
        }
    }
}

extension OpenRouter.Realtime {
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

extension OpenRouter.Realtime {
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
