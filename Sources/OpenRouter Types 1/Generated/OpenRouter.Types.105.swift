public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionEstimateAnswer: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ExtractionEstimateAnswer.TypeValue
        public var confidence: Double?
        public var guess: OpenRouter.ExtractionEstimateAnswer.Guess?
        public var mean: OpenRouter.ExtractionEstimateAnswer.Mean?
        public var median: OpenRouter.ExtractionEstimateAnswer.Median?
        public var pAbove: Double?
        public var pBelow: Double?
        public var pNull: Double?
        public var p10: OpenRouter.ExtractionEstimateAnswer.P10?
        public var p90: OpenRouter.ExtractionEstimateAnswer.P90?
        public var quantiles: [OpenRouter.ExtractionEstimateAnswer.Quantiles]?
        public var source: OpenRouter.ExtractionEstimateAnswer.Source?
        public var spellConfidence: Double?
        public var value: OpenRouter.ExtractionEstimateAnswer.Value?

        public init(
            confidence: Double? = nil,
            guess: OpenRouter.ExtractionEstimateAnswer.Guess? = nil,
            mean: OpenRouter.ExtractionEstimateAnswer.Mean? = nil,
            median: OpenRouter.ExtractionEstimateAnswer.Median? = nil,
            pAbove: Double? = nil,
            pBelow: Double? = nil,
            pNull: Double? = nil,
            p10: OpenRouter.ExtractionEstimateAnswer.P10? = nil,
            p90: OpenRouter.ExtractionEstimateAnswer.P90? = nil,
            quantiles: [OpenRouter.ExtractionEstimateAnswer.Quantiles]? = nil,
            source: OpenRouter.ExtractionEstimateAnswer.Source? = nil,
            spellConfidence: Double? = nil,
            value: OpenRouter.ExtractionEstimateAnswer.Value? = nil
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
            self.type = .estimate
        }

        private init(
            type: OpenRouter.ExtractionEstimateAnswer.TypeValue,
            confidence: Double?,
            guess: OpenRouter.ExtractionEstimateAnswer.Guess?,
            mean: OpenRouter.ExtractionEstimateAnswer.Mean?,
            median: OpenRouter.ExtractionEstimateAnswer.Median?,
            pAbove: Double?,
            pBelow: Double?,
            pNull: Double?,
            p10: OpenRouter.ExtractionEstimateAnswer.P10?,
            p90: OpenRouter.ExtractionEstimateAnswer.P90?,
            quantiles: [OpenRouter.ExtractionEstimateAnswer.Quantiles]?,
            source: OpenRouter.ExtractionEstimateAnswer.Source?,
            spellConfidence: Double?,
            value: OpenRouter.ExtractionEstimateAnswer.Value?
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

extension OpenRouter.ExtractionEstimateAnswer.Guess {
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

extension OpenRouter.ExtractionEstimateAnswer.Mean {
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

extension OpenRouter.ExtractionEstimateAnswer.Median {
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

extension OpenRouter.ExtractionEstimateAnswer.P10 {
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

extension OpenRouter.ExtractionEstimateAnswer.P90 {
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

extension OpenRouter.ExtractionEstimateAnswer.Quantiles {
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

extension OpenRouter.ExtractionEstimateAnswer.Source {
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

extension OpenRouter.ExtractionEstimateAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionEstimateAnswer.Value {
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

extension OpenRouter.ExtractionEstimateAnswer {
    public enum Guess: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateAnswer {
    public enum Mean: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateAnswer {
    public enum Median: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateAnswer {
    public enum P10: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateAnswer {
    public enum P90: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateAnswer {
    public enum Quantiles: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateAnswer {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case state
        case image
        case document
        case other(String)
    }
}

extension OpenRouter.ExtractionEstimateAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case estimate
    }
}

extension OpenRouter.ExtractionEstimateAnswer {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
