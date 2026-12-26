public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STTUsage: Hashable, Sendable, JSON.Coded {
        public var cost: Double?
        public var inputTokens: Int64?
        public var outputTokens: Int64?
        public var seconds: Double?
        public var totalTokens: Int64?

        public init(cost: Double? = nil, inputTokens: Int64? = nil, outputTokens: Int64? = nil, seconds: Double? = nil, totalTokens: Int64? = nil) {
            self.cost = cost
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.seconds = seconds
            self.totalTokens = totalTokens
        }
    }
}
