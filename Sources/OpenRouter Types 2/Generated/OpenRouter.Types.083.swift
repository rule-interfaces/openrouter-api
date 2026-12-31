public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningTextContent: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.ReasoningTextContent.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .reasoningText
        }

        private init(text: String, type: OpenRouter.ReasoningTextContent.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.ReasoningTextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningText = "reasoning_text"
    }
}
