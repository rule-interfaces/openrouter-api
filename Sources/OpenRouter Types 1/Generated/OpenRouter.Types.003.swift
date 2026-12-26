public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsNoulQuestion: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsNoulQuestion.TypeValue
        public var criteria: OpenRouter.DecisionsNoulQuestion.Criteria?
        public var instructions: OpenRouter.DecisionsNoulQuestion.Instructions?

        public init(criteria: OpenRouter.DecisionsNoulQuestion.Criteria? = nil, instructions: OpenRouter.DecisionsNoulQuestion.Instructions? = nil) {
            self.criteria = criteria
            self.instructions = instructions
            self.type = .noul
        }

        private init(type: OpenRouter.DecisionsNoulQuestion.TypeValue, criteria: OpenRouter.DecisionsNoulQuestion.Criteria?, instructions: OpenRouter.DecisionsNoulQuestion.Instructions?) {
            self.type = type
            self.criteria = criteria
            self.instructions = instructions
        }
    }
}

extension OpenRouter.DecisionsNoulQuestion.Criteria.False {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsNoulQuestion.Criteria.True {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsNoulQuestion.Criteria {
    public enum False: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsNoulQuestion.Criteria {
    public enum True: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsNoulQuestion.Instructions {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsNoulQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsNoulQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var `false`: OpenRouter.DecisionsNoulQuestion.Criteria.False?
        public var `true`: OpenRouter.DecisionsNoulQuestion.Criteria.True?

        public init(false: OpenRouter.DecisionsNoulQuestion.Criteria.False? = nil, true: OpenRouter.DecisionsNoulQuestion.Criteria.True? = nil) {
            self.`false` = `false`
            self.`true` = `true`
        }
    }
}

extension OpenRouter.DecisionsNoulQuestion {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsNoulQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noul
    }
}
