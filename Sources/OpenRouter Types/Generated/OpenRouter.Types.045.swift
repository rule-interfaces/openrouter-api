public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsChoiceAnswer: Hashable, Sendable, JSON.Coded {
        public var choice: String
        public let type: OpenRouter.DecisionsChoiceAnswer.TypeValue
        public var confidence: Double?
        public var evidence: [OpenRouter.DecisionsEvidence]?
        public var probabilities: [String: Double]?

        public init(choice: String, confidence: Double? = nil, evidence: [OpenRouter.DecisionsEvidence]? = nil, probabilities: [String: Double]? = nil) {
            self.choice = choice
            self.confidence = confidence
            self.evidence = evidence
            self.probabilities = probabilities
            self.type = .choice
        }

        private init(choice: String, type: OpenRouter.DecisionsChoiceAnswer.TypeValue, confidence: Double?, evidence: [OpenRouter.DecisionsEvidence]?, probabilities: [String: Double]?) {
            self.choice = choice
            self.type = type
            self.confidence = confidence
            self.evidence = evidence
            self.probabilities = probabilities
        }
    }
}

extension OpenRouter.DecisionsChoiceAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsChoiceAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case choice
    }
}
