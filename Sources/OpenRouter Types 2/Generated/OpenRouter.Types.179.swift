public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnifiedBenchmarksSearchRunConfig: Hashable, Sendable, JSON.Coded {
        public var maxAgentTurns: Int64?
        public var reasoningEffort: String?
        public var temperature: Double?

        public init(maxAgentTurns: Int64? = nil, reasoningEffort: String? = nil, temperature: Double? = nil) {
            self.maxAgentTurns = maxAgentTurns
            self.reasoningEffort = reasoningEffort
            self.temperature = temperature
        }
    }
}
