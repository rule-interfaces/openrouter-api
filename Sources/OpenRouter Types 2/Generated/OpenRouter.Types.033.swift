public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetFilter: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var `operator`: OpenRouter.SetFilter.Operator
        public var value: [OpenRouter.SetFilter.Value]
        public var includeUnset: Bool?

        public init(field: String, operator: OpenRouter.SetFilter.Operator, value: [OpenRouter.SetFilter.Value], includeUnset: Bool? = nil) {
            self.field = field
            self.`operator` = `operator`
            self.value = value
            self.includeUnset = includeUnset
        }
    }
}

extension OpenRouter.SetFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "not_in": .notIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .notIn: "not_in"
        case .other(let value): value
        }
    }
}

extension OpenRouter.SetFilter.Value {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.SetFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case other(String)
    }
}

extension OpenRouter.SetFilter {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
