public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsNoulAnswer: Hashable, Sendable, JSON.Coded {
        public var noul: Double
        public let type: OpenRouter.DecisionsNoulAnswer.TypeValue
        public var confidence: Double?
        public var evidence: [OpenRouter.DecisionsEvidence]?

        public init(noul: Double, confidence: Double? = nil, evidence: [OpenRouter.DecisionsEvidence]? = nil) {
            self.noul = noul
            self.confidence = confidence
            self.evidence = evidence
            self.type = .noul
        }

        private init(noul: Double, type: OpenRouter.DecisionsNoulAnswer.TypeValue, confidence: Double?, evidence: [OpenRouter.DecisionsEvidence]?) {
            self.noul = noul
            self.type = type
            self.confidence = confidence
            self.evidence = evidence
        }
    }
}

extension OpenRouter.DecisionsNoulAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsNoulAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noul
    }
}
