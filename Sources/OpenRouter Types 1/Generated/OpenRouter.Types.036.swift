public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1PredicateQuestion: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsV1PredicateQuestion.TypeValue
        public var criteria: OpenRouter.DecisionsV1PredicateQuestion.Criteria?
        public var instructions: OpenRouter.DecisionsV1PredicateQuestion.Instructions?

        public init(criteria: OpenRouter.DecisionsV1PredicateQuestion.Criteria? = nil, instructions: OpenRouter.DecisionsV1PredicateQuestion.Instructions? = nil) {
            self.criteria = criteria
            self.instructions = instructions
            self.type = .predicate
        }

        private init(
            type: OpenRouter.DecisionsV1PredicateQuestion.TypeValue,
            criteria: OpenRouter.DecisionsV1PredicateQuestion.Criteria?,
            instructions: OpenRouter.DecisionsV1PredicateQuestion.Instructions?
        ) {
            self.type = type
            self.criteria = criteria
            self.instructions = instructions
        }
    }
}

extension OpenRouter.DecisionsV1PredicateQuestion.Criteria.False {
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

extension OpenRouter.DecisionsV1PredicateQuestion.Criteria.True {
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

extension OpenRouter.DecisionsV1PredicateQuestion.Criteria {
    public enum False: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1PredicateQuestion.Criteria {
    public enum True: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1PredicateQuestion.Instructions {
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

extension OpenRouter.DecisionsV1PredicateQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsV1PredicateQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var `false`: OpenRouter.DecisionsV1PredicateQuestion.Criteria.False?
        public var `true`: OpenRouter.DecisionsV1PredicateQuestion.Criteria.True?

        public init(false: OpenRouter.DecisionsV1PredicateQuestion.Criteria.False? = nil, true: OpenRouter.DecisionsV1PredicateQuestion.Criteria.True? = nil) {
            self.`false` = `false`
            self.`true` = `true`
        }
    }
}

extension OpenRouter.DecisionsV1PredicateQuestion {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1PredicateQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predicate
    }
}
