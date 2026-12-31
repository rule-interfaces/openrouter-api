public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1ExtractEstimateAnswer: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsV1ExtractEstimateAnswer.TypeValue
        public var confidence: Double?
        public var guess: OpenRouter.DecisionsV1ExtractEstimateAnswer.Guess?
        public var mean: OpenRouter.DecisionsV1ExtractEstimateAnswer.Mean?
        public var median: OpenRouter.DecisionsV1ExtractEstimateAnswer.Median?
        public var pAbove: Double?
        public var pBelow: Double?
        public var pNull: Double?
        public var p10: OpenRouter.DecisionsV1ExtractEstimateAnswer.P10?
        public var p90: OpenRouter.DecisionsV1ExtractEstimateAnswer.P90?
        public var quantiles: [OpenRouter.DecisionsV1ExtractEstimateAnswer.Quantiles]?
        public var source: OpenRouter.DecisionsV1ExtractEstimateAnswer.Source?
        public var spellConfidence: Double?
        public var value: OpenRouter.DecisionsV1ExtractEstimateAnswer.Value?

        public init(
            confidence: Double? = nil,
            guess: OpenRouter.DecisionsV1ExtractEstimateAnswer.Guess? = nil,
            mean: OpenRouter.DecisionsV1ExtractEstimateAnswer.Mean? = nil,
            median: OpenRouter.DecisionsV1ExtractEstimateAnswer.Median? = nil,
            pAbove: Double? = nil,
            pBelow: Double? = nil,
            pNull: Double? = nil,
            p10: OpenRouter.DecisionsV1ExtractEstimateAnswer.P10? = nil,
            p90: OpenRouter.DecisionsV1ExtractEstimateAnswer.P90? = nil,
            quantiles: [OpenRouter.DecisionsV1ExtractEstimateAnswer.Quantiles]? = nil,
            source: OpenRouter.DecisionsV1ExtractEstimateAnswer.Source? = nil,
            spellConfidence: Double? = nil,
            value: OpenRouter.DecisionsV1ExtractEstimateAnswer.Value? = nil
        ) {
            self.confidence = confidence
            self.guess = guess
            self.mean = mean
            self.median = median
            self.pAbove = pAbove
            self.pBelow = pBelow
            self.pNull = pNull
            self.p10 = p10
            self.p90 = p90
            self.quantiles = quantiles
            self.source = source
            self.spellConfidence = spellConfidence
            self.value = value
            self.type = .extractEstimate
        }

        private init(
            type: OpenRouter.DecisionsV1ExtractEstimateAnswer.TypeValue,
            confidence: Double?,
            guess: OpenRouter.DecisionsV1ExtractEstimateAnswer.Guess?,
            mean: OpenRouter.DecisionsV1ExtractEstimateAnswer.Mean?,
            median: OpenRouter.DecisionsV1ExtractEstimateAnswer.Median?,
            pAbove: Double?,
            pBelow: Double?,
            pNull: Double?,
            p10: OpenRouter.DecisionsV1ExtractEstimateAnswer.P10?,
            p90: OpenRouter.DecisionsV1ExtractEstimateAnswer.P90?,
            quantiles: [OpenRouter.DecisionsV1ExtractEstimateAnswer.Quantiles]?,
            source: OpenRouter.DecisionsV1ExtractEstimateAnswer.Source?,
            spellConfidence: Double?,
            value: OpenRouter.DecisionsV1ExtractEstimateAnswer.Value?
        ) {
            self.type = type
            self.confidence = confidence
            self.guess = guess
            self.mean = mean
            self.median = median
            self.pAbove = pAbove
            self.pBelow = pBelow
            self.pNull = pNull
            self.p10 = p10
            self.p90 = p90
            self.quantiles = quantiles
            self.source = source
            self.spellConfidence = spellConfidence
            self.value = value
        }
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.Guess {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.Mean {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.Median {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.P10 {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.P90 {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.Quantiles {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.Source {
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

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer.Value {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum Guess: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum Mean: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum Median: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum P10: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum P90: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum Quantiles: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case state
        case image
        case document
        case other(String)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case extractEstimate = "extract_estimate"
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateAnswer {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
