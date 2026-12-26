public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsScoreQuestion: Hashable, Sendable, JSON.Coded {
        public var criteria: [OpenRouter.DecisionsScoreQuestion.Criteria]
        public let type: OpenRouter.DecisionsScoreQuestion.TypeValue
        public var instructions: OpenRouter.DecisionsScoreQuestion.Instructions?

        public init(criteria: [OpenRouter.DecisionsScoreQuestion.Criteria], instructions: OpenRouter.DecisionsScoreQuestion.Instructions? = nil) {
            self.criteria = criteria
            self.instructions = instructions
            self.type = .score
        }

        private init(criteria: [OpenRouter.DecisionsScoreQuestion.Criteria], type: OpenRouter.DecisionsScoreQuestion.TypeValue, instructions: OpenRouter.DecisionsScoreQuestion.Instructions?) {
            self.criteria = criteria
            self.type = type
            self.instructions = instructions
        }
    }
}

extension OpenRouter.DecisionsScoreQuestion.Criteria {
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

extension OpenRouter.DecisionsScoreQuestion.Instructions {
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

extension OpenRouter.DecisionsScoreQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsScoreQuestion {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsScoreQuestion {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsScoreQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}
