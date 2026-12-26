public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionForecastAnswer: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ExtractionForecastAnswer.TypeValue
        public var confidence: Double?
        public var guess: [OpenRouter.ExtractionForecastAnswer.Guess]?
        public var mean: [OpenRouter.ExtractionForecastAnswer.Mean]?
        public var median: [OpenRouter.ExtractionForecastAnswer.Median]?
        public var pNull: Double?
        public var p10: [OpenRouter.ExtractionForecastAnswer.P10]?
        public var p90: [OpenRouter.ExtractionForecastAnswer.P90]?
        public var source: OpenRouter.ExtractionForecastAnswer.Source?
        public var spellConfidence: Double?
        public var steps: [OpenRouter.ExtractionForecastStep]?
        public var value: [OpenRouter.ExtractionForecastAnswer.Value]?

        public init(
            confidence: Double? = nil,
            guess: [OpenRouter.ExtractionForecastAnswer.Guess]? = nil,
            mean: [OpenRouter.ExtractionForecastAnswer.Mean]? = nil,
            median: [OpenRouter.ExtractionForecastAnswer.Median]? = nil,
            pNull: Double? = nil,
            p10: [OpenRouter.ExtractionForecastAnswer.P10]? = nil,
            p90: [OpenRouter.ExtractionForecastAnswer.P90]? = nil,
            source: OpenRouter.ExtractionForecastAnswer.Source? = nil,
            spellConfidence: Double? = nil,
            steps: [OpenRouter.ExtractionForecastStep]? = nil,
            value: [OpenRouter.ExtractionForecastAnswer.Value]? = nil
        ) {
            self.confidence = confidence
            self.guess = guess
            self.mean = mean
            self.median = median
            self.pNull = pNull
            self.p10 = p10
            self.p90 = p90
            self.source = source
            self.spellConfidence = spellConfidence
            self.steps = steps
            self.value = value
            self.type = .forecast
        }

        private init(
            type: OpenRouter.ExtractionForecastAnswer.TypeValue,
            confidence: Double?,
            guess: [OpenRouter.ExtractionForecastAnswer.Guess]?,
            mean: [OpenRouter.ExtractionForecastAnswer.Mean]?,
            median: [OpenRouter.ExtractionForecastAnswer.Median]?,
            pNull: Double?,
            p10: [OpenRouter.ExtractionForecastAnswer.P10]?,
            p90: [OpenRouter.ExtractionForecastAnswer.P90]?,
            source: OpenRouter.ExtractionForecastAnswer.Source?,
            spellConfidence: Double?,
            steps: [OpenRouter.ExtractionForecastStep]?,
            value: [OpenRouter.ExtractionForecastAnswer.Value]?
        ) {
            self.type = type
            self.confidence = confidence
            self.guess = guess
            self.mean = mean
            self.median = median
            self.pNull = pNull
            self.p10 = p10
            self.p90 = p90
            self.source = source
            self.spellConfidence = spellConfidence
            self.steps = steps
            self.value = value
        }
    }
}

extension OpenRouter.ExtractionForecastAnswer.Guess {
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

extension OpenRouter.ExtractionForecastAnswer.Mean {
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

extension OpenRouter.ExtractionForecastAnswer.Median {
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

extension OpenRouter.ExtractionForecastAnswer.P10 {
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

extension OpenRouter.ExtractionForecastAnswer.P90 {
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

extension OpenRouter.ExtractionForecastAnswer.Source {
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

extension OpenRouter.ExtractionForecastAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionForecastAnswer.Value {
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

extension OpenRouter.ExtractionForecastAnswer {
    public enum Guess: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastAnswer {
    public enum Mean: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastAnswer {
    public enum Median: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastAnswer {
    public enum P10: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastAnswer {
    public enum P90: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastAnswer {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case state
        case image
        case document
        case other(String)
    }
}

extension OpenRouter.ExtractionForecastAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forecast
    }
}

extension OpenRouter.ExtractionForecastAnswer {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
