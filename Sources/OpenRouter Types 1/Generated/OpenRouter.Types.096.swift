public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsRefusalAnswer: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsRefusalAnswer.TypeValue

        public init() {
            self.type = .refusal
        }

        private init(type: OpenRouter.DecisionsRefusalAnswer.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.DecisionsRefusalAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsRefusalAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
