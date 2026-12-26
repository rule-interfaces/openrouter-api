public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicWebFetchBlock: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.AnthropicDocumentBlock
        public let type: OpenRouter.AnthropicWebFetchBlock.TypeValue
        public var url: String
        public var retrievedAt: String?

        public init(content: OpenRouter.AnthropicDocumentBlock, url: String, retrievedAt: String? = nil) {
            self.content = content
            self.url = url
            self.retrievedAt = retrievedAt
            self.type = .webFetchResult
        }

        private init(content: OpenRouter.AnthropicDocumentBlock, type: OpenRouter.AnthropicWebFetchBlock.TypeValue, url: String, retrievedAt: String?) {
            self.content = content
            self.type = type
            self.url = url
            self.retrievedAt = retrievedAt
        }
    }
}

extension OpenRouter.AnthropicWebFetchBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicWebFetchBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webFetchResult = "web_fetch_result"
    }
}
