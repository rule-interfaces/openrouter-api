public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum ChatAnnotation: Hashable, Sendable, JSON.Coded {
        indirect case chatFileAnnotation(OpenRouter.ChatFileAnnotation)
        indirect case chatUrlCitationAnnotation(OpenRouter.ChatUrlCitationAnnotation)
        indirect case chatWebSearchCitationAnnotation(OpenRouter.ChatWebSearchCitationAnnotation)
        case other(JSON)
    }
}

extension OpenRouter.ChatAnnotation {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .chatFileAnnotation(try OpenRouter.ChatFileAnnotation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url_citation") { return .chatUrlCitationAnnotation(try OpenRouter.ChatUrlCitationAnnotation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_citation") { return .chatWebSearchCitationAnnotation(try OpenRouter.ChatWebSearchCitationAnnotation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatFileAnnotation(let value): try OpenRouter.ChatFileAnnotation.coder.json(value)
                case .chatUrlCitationAnnotation(let value): try OpenRouter.ChatUrlCitationAnnotation.coder.json(value)
                case .chatWebSearchCitationAnnotation(let value): try OpenRouter.ChatWebSearchCitationAnnotation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
