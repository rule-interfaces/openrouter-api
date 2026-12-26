public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicTextBlock: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.AnthropicTextBlock.TypeValue
        public var citations: [OpenRouter.AnthropicTextCitation]?

        public init(text: String, citations: [OpenRouter.AnthropicTextCitation]? = nil) {
            self.text = text
            self.citations = citations
            self.type = .text
        }

        private init(text: String, type: OpenRouter.AnthropicTextBlock.TypeValue, citations: [OpenRouter.AnthropicTextCitation]?) {
            self.text = text
            self.type = type
            self.citations = citations
        }
    }
}

extension OpenRouter.AnthropicTextBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicTextBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
