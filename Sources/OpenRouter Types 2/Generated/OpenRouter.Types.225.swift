public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum AnthropicTextCitation: Hashable, Sendable, JSON.Coded {
        indirect case anthropicCitationCharLocation(OpenRouter.AnthropicCitationCharLocation)
        indirect case anthropicCitationPageLocation(OpenRouter.AnthropicCitationPageLocation)
        indirect case anthropicCitationContentBlockLocation(OpenRouter.AnthropicCitationContentBlockLocation)
        indirect case anthropicCitationWebSearchResultLocation(OpenRouter.AnthropicCitationWebSearchResultLocation)
        indirect case anthropicCitationSearchResultLocation(OpenRouter.AnthropicCitationSearchResultLocation)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicTextCitation {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("search_result_location") {
                    return .anthropicCitationSearchResultLocation(try OpenRouter.AnthropicCitationSearchResultLocation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("char_location") { return .anthropicCitationCharLocation(try OpenRouter.AnthropicCitationCharLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("page_location") { return .anthropicCitationPageLocation(try OpenRouter.AnthropicCitationPageLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("content_block_location") {
                    return .anthropicCitationContentBlockLocation(try OpenRouter.AnthropicCitationContentBlockLocation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search_result_location") {
                    return .anthropicCitationWebSearchResultLocation(try OpenRouter.AnthropicCitationWebSearchResultLocation.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicCitationCharLocation(let value): try OpenRouter.AnthropicCitationCharLocation.coder.json(value)
                case .anthropicCitationPageLocation(let value): try OpenRouter.AnthropicCitationPageLocation.coder.json(value)
                case .anthropicCitationContentBlockLocation(let value): try OpenRouter.AnthropicCitationContentBlockLocation.coder.json(value)
                case .anthropicCitationWebSearchResultLocation(let value): try OpenRouter.AnthropicCitationWebSearchResultLocation.coder.json(value)
                case .anthropicCitationSearchResultLocation(let value): try OpenRouter.AnthropicCitationSearchResultLocation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
