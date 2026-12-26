public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationUpdate: Hashable, Sendable, JSON.Coded {
        public var reasoning: OpenRouter.ConfigurationUpdateReasoning

        public init(reasoning: OpenRouter.ConfigurationUpdateReasoning) {
            self.reasoning = reasoning
        }
    }
}
