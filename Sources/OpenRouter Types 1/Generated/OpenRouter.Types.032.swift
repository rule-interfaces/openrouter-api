public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatFormatGrammarConfig: Hashable, Sendable, JSON.Coded {
        public var grammar: String
        public let type: OpenRouter.ChatFormatGrammarConfig.TypeValue

        public init(grammar: String) {
            self.grammar = grammar
            self.type = .grammar
        }

        private init(grammar: String, type: OpenRouter.ChatFormatGrammarConfig.TypeValue) {
            self.grammar = grammar
            self.type = type
        }
    }
}

extension OpenRouter.ChatFormatGrammarConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFormatGrammarConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grammar
    }
}
