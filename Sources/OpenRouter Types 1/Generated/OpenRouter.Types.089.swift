public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClassifierScalarFilter: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var `operator`: OpenRouter.ClassifierScalarFilter.Operator
        public var value: OpenRouter.ClassifierScalarFilter.Value

        public init(field: String, operator: OpenRouter.ClassifierScalarFilter.Operator, value: OpenRouter.ClassifierScalarFilter.Value) {
            self.field = field
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension OpenRouter.ClassifierScalarFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "neq": .neq
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .neq: "neq"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ClassifierScalarFilter.Value {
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

extension OpenRouter.ClassifierScalarFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case neq
        case other(String)
    }
}

extension OpenRouter.ClassifierScalarFilter {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
