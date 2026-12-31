public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionsUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var cost: Double?
        public var imageTokens: Int64?
        public var passes: Int64?
        public var schemaTokens: Int64?
        public var stateTokens: Int64?

        public init(inputTokens: Int64, outputTokens: Int64, cost: Double? = nil, imageTokens: Int64? = nil, passes: Int64? = nil, schemaTokens: Int64? = nil, stateTokens: Int64? = nil) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.cost = cost
            self.imageTokens = imageTokens
            self.passes = passes
            self.schemaTokens = schemaTokens
            self.stateTokens = stateTokens
        }
    }
}
