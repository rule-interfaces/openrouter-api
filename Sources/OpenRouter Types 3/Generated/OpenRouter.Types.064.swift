public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum PreferredMinThroughput: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case percentileThroughputCutoffs(OpenRouter.PercentileThroughputCutoffs)
        case other(JSON)
    }
}

extension OpenRouter.PreferredMinThroughput {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .percentileThroughputCutoffs(try OpenRouter.PercentileThroughputCutoffs.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .percentileThroughputCutoffs(let value): try OpenRouter.PercentileThroughputCutoffs.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
