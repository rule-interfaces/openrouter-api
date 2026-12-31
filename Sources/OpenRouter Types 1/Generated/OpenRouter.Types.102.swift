public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionDurationAnswer: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ExtractionDurationAnswer.TypeValue
        public var confidence: Double?
        public var guess: Double?
        public var pNull: Double?
        public var source: OpenRouter.ExtractionDurationAnswer.Source?
        public var span: [Int64]?
        public var spellConfidence: Double?
        public var unit: String?
        public var value: Double?

        public init(
            confidence: Double? = nil,
            guess: Double? = nil,
            pNull: Double? = nil,
            source: OpenRouter.ExtractionDurationAnswer.Source? = nil,
            span: [Int64]? = nil,
            spellConfidence: Double? = nil,
            unit: String? = nil,
            value: Double? = nil
        ) {
            self.confidence = confidence
            self.guess = guess
            self.pNull = pNull
            self.source = source
            self.span = span
            self.spellConfidence = spellConfidence
            self.unit = unit
            self.value = value
            self.type = .duration
        }

        private init(
            type: OpenRouter.ExtractionDurationAnswer.TypeValue,
            confidence: Double?,
            guess: Double?,
            pNull: Double?,
            source: OpenRouter.ExtractionDurationAnswer.Source?,
            span: [Int64]?,
            spellConfidence: Double?,
            unit: String?,
            value: Double?
        ) {
            self.type = type
            self.confidence = confidence
            self.guess = guess
            self.pNull = pNull
            self.source = source
            self.span = span
            self.spellConfidence = spellConfidence
            self.unit = unit
            self.value = value
        }
    }
}

extension OpenRouter.ExtractionDurationAnswer.Source {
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

extension OpenRouter.ExtractionDurationAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionDurationAnswer {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case state
        case image
        case document
        case other(String)
    }
}

extension OpenRouter.ExtractionDurationAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duration
    }
}
