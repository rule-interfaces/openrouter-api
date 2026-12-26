public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicWebSearchResultBlockParam: Hashable, Sendable, JSON.Coded {
        public var encryptedContent: String
        public var title: String
        public let type: OpenRouter.AnthropicWebSearchResultBlockParam.TypeValue
        public var url: String
        public var pageAge: String?

        public init(encryptedContent: String, title: String, url: String, pageAge: String? = nil) {
            self.encryptedContent = encryptedContent
            self.title = title
            self.url = url
            self.pageAge = pageAge
            self.type = .webSearchResult
        }

        private init(encryptedContent: String, title: String, type: OpenRouter.AnthropicWebSearchResultBlockParam.TypeValue, url: String, pageAge: String?) {
            self.encryptedContent = encryptedContent
            self.title = title
            self.type = type
            self.url = url
            self.pageAge = pageAge
        }
    }
}

extension OpenRouter.AnthropicWebSearchResultBlockParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicWebSearchResultBlockParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchResult = "web_search_result"
    }
}
