public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum PreferredMaxLatency: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case percentileLatencyCutoffs(OpenRouter.PercentileLatencyCutoffs)
        case other(JSON)
    }
}

extension OpenRouter.PreferredMaxLatency {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .percentileLatencyCutoffs(try OpenRouter.PercentileLatencyCutoffs.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .percentileLatencyCutoffs(let value): try OpenRouter.PercentileLatencyCutoffs.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
