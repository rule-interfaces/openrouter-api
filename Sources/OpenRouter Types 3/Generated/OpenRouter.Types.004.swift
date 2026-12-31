public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum SpeechInput: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.SpeechTurn])
        case other(JSON)
    }
}

extension OpenRouter.SpeechInput {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.SpeechTurn.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.SpeechTurn.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
