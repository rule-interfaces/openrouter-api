public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicSearchResultBlockParam: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.AnthropicTextBlockParam]
        public var source: String
        public var title: String
        public let type: OpenRouter.AnthropicSearchResultBlockParam.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var citations: OpenRouter.AnthropicSearchResultBlockParam.Citations?

        public init(
            content: [OpenRouter.AnthropicTextBlockParam],
            source: String,
            title: String,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            citations: OpenRouter.AnthropicSearchResultBlockParam.Citations? = nil
        ) {
            self.content = content
            self.source = source
            self.title = title
            self.cacheControl = cacheControl
            self.citations = citations
            self.type = .searchResult
        }

        private init(
            content: [OpenRouter.AnthropicTextBlockParam],
            source: String,
            title: String,
            type: OpenRouter.AnthropicSearchResultBlockParam.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            citations: OpenRouter.AnthropicSearchResultBlockParam.Citations?
        ) {
            self.content = content
            self.source = source
            self.title = title
            self.type = type
            self.cacheControl = cacheControl
            self.citations = citations
        }
    }
}

extension OpenRouter.AnthropicSearchResultBlockParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicSearchResultBlockParam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Citations: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension OpenRouter.AnthropicSearchResultBlockParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchResult = "search_result"
    }
}
