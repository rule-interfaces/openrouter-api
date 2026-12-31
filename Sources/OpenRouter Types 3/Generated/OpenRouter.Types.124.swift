public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake)
    public struct ThreeDGeneration: Hashable, Sendable, JSON.Coded {
        public var latency: OpenRouter.PercentileStats?
        public var requestCount: Int64?
        public var throughput: OpenRouter.PercentileStats?

        public init(latency: OpenRouter.PercentileStats? = nil, requestCount: Int64? = nil, throughput: OpenRouter.PercentileStats? = nil) {
            self.latency = latency
            self.requestCount = requestCount
            self.throughput = throughput
        }
    }
}
