public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum ClassifierFiltersFilter: Hashable, Sendable, JSON.Coded {
        indirect case classifierScalarFilter(OpenRouter.ClassifierScalarFilter)
        indirect case classifierSetFilter(OpenRouter.ClassifierSetFilter)
        case other(JSON)
    }
}

extension OpenRouter.ClassifierFiltersFilter {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["field", "operator", "value"]) {
                    do throws(JSON.Error) {
                        return .classifierScalarFilter(try OpenRouter.ClassifierScalarFilter.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenRouter.has(json, ["field", "operator", "value"]) { return .classifierSetFilter(try OpenRouter.ClassifierSetFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .classifierScalarFilter(let value): try OpenRouter.ClassifierScalarFilter.coder.json(value)
                case .classifierSetFilter(let value): try OpenRouter.ClassifierSetFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
