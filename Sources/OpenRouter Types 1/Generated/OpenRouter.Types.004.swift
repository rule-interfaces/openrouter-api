public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsChoiceQuestion: Hashable, Sendable, JSON.Coded {
        public var criteria: [String: OpenRouter.DecisionsChoiceQuestion.Criteria?]
        public let type: OpenRouter.DecisionsChoiceQuestion.TypeValue
        public var instructions: OpenRouter.DecisionsChoiceQuestion.Instructions?

        public init(criteria: [String: OpenRouter.DecisionsChoiceQuestion.Criteria?], instructions: OpenRouter.DecisionsChoiceQuestion.Instructions? = nil) {
            self.criteria = criteria
            self.instructions = instructions
            self.type = .choice
        }

        private init(
            criteria: [String: OpenRouter.DecisionsChoiceQuestion.Criteria?],
            type: OpenRouter.DecisionsChoiceQuestion.TypeValue,
            instructions: OpenRouter.DecisionsChoiceQuestion.Instructions?
        ) {
            self.criteria = criteria
            self.type = type
            self.instructions = instructions
        }
    }
}

extension OpenRouter.DecisionsChoiceQuestion.Criteria {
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

extension OpenRouter.DecisionsChoiceQuestion.Instructions {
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

extension OpenRouter.DecisionsChoiceQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsChoiceQuestion {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsChoiceQuestion {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsChoiceQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case choice
    }
}
