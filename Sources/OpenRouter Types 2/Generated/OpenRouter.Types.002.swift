public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operator: Hashable, Sendable, JSON.Coded {
        public var name: OpenRouter.Operator.Name
        public var valueType: OpenRouter.Operator.ValueType

        public init(name: OpenRouter.Operator.Name, valueType: OpenRouter.Operator.ValueType) {
            self.name = name
            self.valueType = valueType
        }
    }
}

extension OpenRouter.Operator.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "neq": .neq
            case "in": .`in`
            case "not_in": .notIn
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .neq: "neq"
        case .`in`: "in"
        case .notIn: "not_in"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension OpenRouter.Operator.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scalar": .scalar
            case "array": .array
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scalar: "scalar"
        case .array: "array"
        case .other(let value): value
        }
    }
}

extension OpenRouter.Operator {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case neq
        case `in`
        case notIn
        case gt
        case gte
        case lt
        case lte
        case other(String)
    }
}

extension OpenRouter.Operator {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scalar
        case array
        case other(String)
    }
}
