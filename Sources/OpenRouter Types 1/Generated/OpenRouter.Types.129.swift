public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1MultiExtractNumberAnswer: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsV1MultiExtractNumberAnswer.TypeValue
        public var confidence: Double?
        public var confidences: [Double]?
        public var guess: [Double]?
        public var pNull: Double?
        public var source: OpenRouter.DecisionsV1MultiExtractNumberAnswer.Source?
        public var spans: [[Int64]?]?
        public var spellConfidence: Double?
        public var value: [Double]?

        public init(
            confidence: Double? = nil,
            confidences: [Double]? = nil,
            guess: [Double]? = nil,
            pNull: Double? = nil,
            source: OpenRouter.DecisionsV1MultiExtractNumberAnswer.Source? = nil,
            spans: [[Int64]?]? = nil,
            spellConfidence: Double? = nil,
            value: [Double]? = nil
        ) {
            self.confidence = confidence
            self.confidences = confidences
            self.guess = guess
            self.pNull = pNull
            self.source = source
            self.spans = spans
            self.spellConfidence = spellConfidence
            self.value = value
            self.type = .multiExtractNumber
        }

        private init(
            type: OpenRouter.DecisionsV1MultiExtractNumberAnswer.TypeValue,
            confidence: Double?,
            confidences: [Double]?,
            guess: [Double]?,
            pNull: Double?,
            source: OpenRouter.DecisionsV1MultiExtractNumberAnswer.Source?,
            spans: [[Int64]?]?,
            spellConfidence: Double?,
            value: [Double]?
        ) {
            self.type = type
            self.confidence = confidence
            self.confidences = confidences
            self.guess = guess
            self.pNull = pNull
            self.source = source
            self.spans = spans
            self.spellConfidence = spellConfidence
            self.value = value
        }
    }
}

extension OpenRouter.DecisionsV1MultiExtractNumberAnswer.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "state": .state
            case "image": .image
            case "document": .document
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .state: "state"
        case .image: "image"
        case .document: "document"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DecisionsV1MultiExtractNumberAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsV1MultiExtractNumberAnswer {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case state
        case image
        case document
        case other(String)
    }
}

extension OpenRouter.DecisionsV1MultiExtractNumberAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiExtractNumber = "multi_extract_number"
    }
}
