public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsMultiChoiceAnswer: Hashable, Sendable, JSON.Coded {
        public var choices: [String]
        public let type: OpenRouter.DecisionsMultiChoiceAnswer.TypeValue
        public var confidence: Double?
        public var probabilities: [String: Double]?

        public init(choices: [String], confidence: Double? = nil, probabilities: [String: Double]? = nil) {
            self.choices = choices
            self.confidence = confidence
            self.probabilities = probabilities
            self.type = .multiChoice
        }

        private init(choices: [String], type: OpenRouter.DecisionsMultiChoiceAnswer.TypeValue, confidence: Double?, probabilities: [String: Double]?) {
            self.choices = choices
            self.type = type
            self.confidence = confidence
            self.probabilities = probabilities
        }
    }
}

extension OpenRouter.DecisionsMultiChoiceAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsMultiChoiceAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiChoice = "multi_choice"
    }
}
