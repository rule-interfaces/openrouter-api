public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum STTInputAudio: Hashable, Sendable, JSON.Coded {
        indirect case sttInlineInputAudio(OpenRouter.STTInlineInputAudio)
        indirect case sttUrlInputAudio(OpenRouter.STTUrlInputAudio)
        case other(JSON)
    }
}

extension OpenRouter.STTInputAudio {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["data", "format"]) { return .sttInlineInputAudio(try OpenRouter.STTInlineInputAudio.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["url"]) { return .sttUrlInputAudio(try OpenRouter.STTUrlInputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sttInlineInputAudio(let value): try OpenRouter.STTInlineInputAudio.coder.json(value)
                case .sttUrlInputAudio(let value): try OpenRouter.STTUrlInputAudio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
