public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case scalarFilter(OpenRouter.ScalarFilter)
        indirect case setFilter(OpenRouter.SetFilter)
        case other(JSON)
    }
}

extension OpenRouter.Filter {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["field", "operator", "value"]) {
                    do throws(JSON.Error) {
                        return .scalarFilter(try OpenRouter.ScalarFilter.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenRouter.has(json, ["field", "operator", "value"]) { return .setFilter(try OpenRouter.SetFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .scalarFilter(let value): try OpenRouter.ScalarFilter.coder.json(value)
                case .setFilter(let value): try OpenRouter.SetFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
