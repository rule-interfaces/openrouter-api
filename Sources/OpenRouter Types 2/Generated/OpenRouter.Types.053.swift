public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopServerToolsWhenMaxTokensUsed: Hashable, Sendable, JSON.Coded {
        public var maxTokens: Int64
        public let type: OpenRouter.StopServerToolsWhenMaxTokensUsed.TypeValue

        public init(maxTokens: Int64) {
            self.maxTokens = maxTokens
            self.type = .maxTokensUsed
        }

        private init(maxTokens: Int64, type: OpenRouter.StopServerToolsWhenMaxTokensUsed.TypeValue) {
            self.maxTokens = maxTokens
            self.type = type
        }
    }
}

extension OpenRouter.StopServerToolsWhenMaxTokensUsed.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.StopServerToolsWhenMaxTokensUsed {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxTokensUsed = "max_tokens_used"
    }
}
