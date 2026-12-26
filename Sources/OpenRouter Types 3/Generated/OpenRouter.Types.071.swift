public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum DeferredToolsSearchStrategy: Hashable, Sendable, JSON.Coded {
        indirect case deferredRegexSearch(OpenRouter.DeferredRegexSearch)
        indirect case deferredBm25Search(OpenRouter.DeferredBm25Search)
        indirect case deferredCustomSearch(OpenRouter.DeferredCustomSearch)
        case other(JSON)
    }
}

extension OpenRouter.DeferredToolsSearchStrategy {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom") { return .deferredCustomSearch(try OpenRouter.DeferredCustomSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("regex") { return .deferredRegexSearch(try OpenRouter.DeferredRegexSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bm25") { return .deferredBm25Search(try OpenRouter.DeferredBm25Search.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deferredRegexSearch(let value): try OpenRouter.DeferredRegexSearch.coder.json(value)
                case .deferredBm25Search(let value): try OpenRouter.DeferredBm25Search.coder.json(value)
                case .deferredCustomSearch(let value): try OpenRouter.DeferredCustomSearch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
