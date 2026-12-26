public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1MultiExtractTextAnswer: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsV1MultiExtractTextAnswer.TypeValue
        public var confidence: Double?
        public var confidences: [Double]?
        public var guess: [String]?
        public var pNull: Double?
        public var source: OpenRouter.DecisionsV1MultiExtractTextAnswer.Source?
        public var spans: [[Int64]?]?
        public var spellConfidence: Double?
        public var value: [String]?

        public init(
            confidence: Double? = nil,
            confidences: [Double]? = nil,
            guess: [String]? = nil,
            pNull: Double? = nil,
            source: OpenRouter.DecisionsV1MultiExtractTextAnswer.Source? = nil,
            spans: [[Int64]?]? = nil,
            spellConfidence: Double? = nil,
            value: [String]? = nil
        ) {
            self.confidence = confidence
            self.confidences = confidences
            self.guess = guess
            self.pNull = pNull
            self.source = source
            self.spans = spans
            self.spellConfidence = spellConfidence
            self.value = value
            self.type = .multiExtractText
        }

        private init(
            type: OpenRouter.DecisionsV1MultiExtractTextAnswer.TypeValue,
            confidence: Double?,
            confidences: [Double]?,
            guess: [String]?,
            pNull: Double?,
            source: OpenRouter.DecisionsV1MultiExtractTextAnswer.Source?,
            spans: [[Int64]?]?,
            spellConfidence: Double?,
            value: [String]?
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

extension OpenRouter.DecisionsV1MultiExtractTextAnswer.Source {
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

extension OpenRouter.DecisionsV1MultiExtractTextAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsV1MultiExtractTextAnswer {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case state
        case image
        case document
        case other(String)
    }
}

extension OpenRouter.DecisionsV1MultiExtractTextAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiExtractText = "multi_extract_text"
    }
}
