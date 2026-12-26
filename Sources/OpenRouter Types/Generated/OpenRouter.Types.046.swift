public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsScoreAnswer: Hashable, Sendable, JSON.Coded {
        public var score: Double
        public let type: OpenRouter.DecisionsScoreAnswer.TypeValue
        public var confidence: Double?
        public var evidence: [OpenRouter.DecisionsEvidence]?
        public var legend: [String: OpenRouter.DecisionsScoreAnswer.Legend]?
        public var probabilities: [String: Double]?

        public init(
            score: Double,
            confidence: Double? = nil,
            evidence: [OpenRouter.DecisionsEvidence]? = nil,
            legend: [String: OpenRouter.DecisionsScoreAnswer.Legend]? = nil,
            probabilities: [String: Double]? = nil
        ) {
            self.score = score
            self.confidence = confidence
            self.evidence = evidence
            self.legend = legend
            self.probabilities = probabilities
            self.type = .score
        }

        private init(
            score: Double,
            type: OpenRouter.DecisionsScoreAnswer.TypeValue,
            confidence: Double?,
            evidence: [OpenRouter.DecisionsEvidence]?,
            legend: [String: OpenRouter.DecisionsScoreAnswer.Legend]?,
            probabilities: [String: Double]?
        ) {
            self.score = score
            self.type = type
            self.confidence = confidence
            self.evidence = evidence
            self.legend = legend
            self.probabilities = probabilities
        }
    }
}

extension OpenRouter.DecisionsScoreAnswer.Legend {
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

extension OpenRouter.DecisionsScoreAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsScoreAnswer {
    public enum Legend: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouter.DecisionsScoreAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}
