public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCitationsConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
