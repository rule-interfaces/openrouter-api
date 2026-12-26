public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionListAnswer: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ExtractionListAnswer.TypeValue
        public var confidence: Double?
        public var confidences: [Double]?
        public var guess: [OpenRouter.ExtractionListAnswer.Guess]?
        public var pNull: Double?
        public var source: OpenRouter.ExtractionListAnswer.Source?
        public var spans: [[Int64]?]?
        public var spellConfidence: Double?
        public var value: [OpenRouter.ExtractionListAnswer.Value]?

        public init(
            confidence: Double? = nil,
            confidences: [Double]? = nil,
            guess: [OpenRouter.ExtractionListAnswer.Guess]? = nil,
            pNull: Double? = nil,
            source: OpenRouter.ExtractionListAnswer.Source? = nil,
            spans: [[Int64]?]? = nil,
            spellConfidence: Double? = nil,
            value: [OpenRouter.ExtractionListAnswer.Value]? = nil
        ) {
            self.confidence = confidence
            self.confidences = confidences
            self.guess = guess
            self.pNull = pNull
            self.source = source
            self.spans = spans
            self.spellConfidence = spellConfidence
            self.value = value
            self.type = .list
        }

        private init(
            type: OpenRouter.ExtractionListAnswer.TypeValue,
            confidence: Double?,
            confidences: [Double]?,
            guess: [OpenRouter.ExtractionListAnswer.Guess]?,
            pNull: Double?,
            source: OpenRouter.ExtractionListAnswer.Source?,
            spans: [[Int64]?]?,
            spellConfidence: Double?,
            value: [OpenRouter.ExtractionListAnswer.Value]?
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

extension OpenRouter.ExtractionListAnswer.Guess {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ExtractionListAnswer.Source {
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

extension OpenRouter.ExtractionListAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionListAnswer.Value {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ExtractionListAnswer {
    public enum Guess: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionListAnswer {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case state
        case image
        case document
        case other(String)
    }
}

extension OpenRouter.ExtractionListAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension OpenRouter.ExtractionListAnswer {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
