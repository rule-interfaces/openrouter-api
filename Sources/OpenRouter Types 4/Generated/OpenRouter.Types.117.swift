public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentReasoningUpdate: Hashable, Sendable, JSON.Coded {
        public var experimental: OpenRouter.ExperimentalReasoning?

        public init(experimental: OpenRouter.ExperimentalReasoning? = nil) {
            self.experimental = experimental
        }
    }
}
