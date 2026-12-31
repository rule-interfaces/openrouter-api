public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerRequestLimits: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Double
        public var promptTokens: Double

        public init(completionTokens: Double, promptTokens: Double) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
        }
    }
}
