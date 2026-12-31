public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicTextBlockParam: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.AnthropicTextBlockParam.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var citations: [OpenRouter.AnthropicTextBlockParam.Citations]?

        public init(text: String, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil, citations: [OpenRouter.AnthropicTextBlockParam.Citations]? = nil) {
            self.text = text
            self.cacheControl = cacheControl
            self.citations = citations
            self.type = .text
        }

        private init(
            text: String,
            type: OpenRouter.AnthropicTextBlockParam.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            citations: [OpenRouter.AnthropicTextBlockParam.Citations]?
        ) {
            self.text = text
            self.type = type
            self.cacheControl = cacheControl
            self.citations = citations
        }
    }
}

extension OpenRouter.AnthropicTextBlockParam.Citations {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("search_result_location") {
                    return .anthropicCitationSearchResultLocationParam(try OpenRouter.AnthropicCitationSearchResultLocationParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("char_location") { return .anthropicCitationCharLocationParam(try OpenRouter.AnthropicCitationCharLocationParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("page_location") { return .anthropicCitationPageLocationParam(try OpenRouter.AnthropicCitationPageLocationParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("content_block_location") {
                    return .anthropicCitationContentBlockLocationParam(try OpenRouter.AnthropicCitationContentBlockLocationParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search_result_location") {
                    return .anthropicCitationWebSearchResultLocationParam(try OpenRouter.AnthropicCitationWebSearchResultLocationParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicCitationCharLocationParam(let value): try OpenRouter.AnthropicCitationCharLocationParam.coder.json(value)
                case .anthropicCitationPageLocationParam(let value): try OpenRouter.AnthropicCitationPageLocationParam.coder.json(value)
                case .anthropicCitationContentBlockLocationParam(let value): try OpenRouter.AnthropicCitationContentBlockLocationParam.coder.json(value)
                case .anthropicCitationWebSearchResultLocationParam(let value): try OpenRouter.AnthropicCitationWebSearchResultLocationParam.coder.json(value)
                case .anthropicCitationSearchResultLocationParam(let value): try OpenRouter.AnthropicCitationSearchResultLocationParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AnthropicTextBlockParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicTextBlockParam {
    public enum Citations: Hashable, Sendable, JSON.Coded {
        indirect case anthropicCitationCharLocationParam(OpenRouter.AnthropicCitationCharLocationParam)
        indirect case anthropicCitationPageLocationParam(OpenRouter.AnthropicCitationPageLocationParam)
        indirect case anthropicCitationContentBlockLocationParam(OpenRouter.AnthropicCitationContentBlockLocationParam)
        indirect case anthropicCitationWebSearchResultLocationParam(OpenRouter.AnthropicCitationWebSearchResultLocationParam)
        indirect case anthropicCitationSearchResultLocationParam(OpenRouter.AnthropicCitationSearchResultLocationParam)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicTextBlockParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
