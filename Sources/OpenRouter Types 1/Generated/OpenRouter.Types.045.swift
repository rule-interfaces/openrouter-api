public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1ExtractForecastQuestion: Hashable, Sendable, JSON.Coded {
        public var criteria: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria
        public let type: OpenRouter.DecisionsV1ExtractForecastQuestion.TypeValue
        public var instructions: String?

        public init(criteria: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria, instructions: String? = nil) {
            self.criteria = criteria
            self.instructions = instructions
            self.type = .extractForecast
        }

        private init(criteria: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria, type: OpenRouter.DecisionsV1ExtractForecastQuestion.TypeValue, instructions: String?) {
            self.criteria = criteria
            self.type = type
            self.instructions = instructions
        }
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "step": .step
            case "minute": .minute
            case "hour": .hour
            case "day": .day
            case "week": .week
            case "month": .month
            case "quarter": .quarter
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .step: "step"
        case .minute: "minute"
        case .hour: "hour"
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .quarter: "quarter"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Max {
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

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Min {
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

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Scale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linear": .linear
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linear: "linear"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Step {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("month")].contains(json) { return .month(try String.coder.parse(json: json)) }
                if json.isString && [.string("year")].contains(json) { return .year(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .month(let value): try String.coder.json(value)
                case .year(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case step
        case minute
        case hour
        case day
        case week
        case month
        case quarter
        case year
        case other(String)
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria {
    public enum Max: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria {
    public enum Min: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria {
    public enum Scale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linear
        case log
        case other(String)
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria {
    public enum Step: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case month(String)
        indirect case year(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var horizon: Int64
        public var interval: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Interval
        public var max: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Max
        public var min: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Min
        public var nullThreshold: Double?
        public var scale: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Scale?
        public var step: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Step?
        public var unit: String?

        public init(
            horizon: Int64,
            interval: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Interval,
            max: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Max,
            min: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Min,
            nullThreshold: Double? = nil,
            scale: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Scale? = nil,
            step: OpenRouter.DecisionsV1ExtractForecastQuestion.Criteria.Step? = nil,
            unit: String? = nil
        ) {
            self.horizon = horizon
            self.interval = interval
            self.max = max
            self.min = min
            self.nullThreshold = nullThreshold
            self.scale = scale
            self.step = step
            self.unit = unit
        }
    }
}

extension OpenRouter.DecisionsV1ExtractForecastQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case extractForecast = "extract_forecast"
    }
}
