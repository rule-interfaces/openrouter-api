public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompoundFilter: Hashable, Sendable, JSON.Coded {
        public var filters: [JSON]
        public var type: OpenRouter.CompoundFilter.TypeValue

        public init(filters: [JSON], type: OpenRouter.CompoundFilter.TypeValue) {
            self.filters = filters
            self.type = type
        }
    }
}

extension OpenRouter.CompoundFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension OpenRouter.CompoundFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
