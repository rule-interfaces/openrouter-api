public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsBoxQuestion: Hashable, Sendable, JSON.Coded {
        public var instructions: OpenRouter.DecisionsBoxQuestion.Instructions
        public let type: OpenRouter.DecisionsBoxQuestion.TypeValue

        public init(instructions: OpenRouter.DecisionsBoxQuestion.Instructions) {
            self.instructions = instructions
            self.type = .box
        }

        private init(instructions: OpenRouter.DecisionsBoxQuestion.Instructions, type: OpenRouter.DecisionsBoxQuestion.TypeValue) {
            self.instructions = instructions
            self.type = type
        }
    }
}

extension OpenRouter.DecisionsBoxQuestion.Instructions {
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

extension OpenRouter.DecisionsBoxQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsBoxQuestion {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsBoxQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case box
    }
}
