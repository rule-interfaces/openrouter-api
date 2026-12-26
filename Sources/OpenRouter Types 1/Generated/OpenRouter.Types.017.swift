public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionForecastField: Hashable, Sendable, JSON.Coded {
        public var horizon: Int64
        public var interval: OpenRouter.ExtractionForecastField.Interval
        public var max: OpenRouter.ExtractionForecastField.Max
        public var min: OpenRouter.ExtractionForecastField.Min
        public let type: OpenRouter.ExtractionForecastField.TypeValue
        public var instructions: String?
        public var nullThreshold: Double?
        public var scale: OpenRouter.ExtractionForecastField.Scale?
        public var step: OpenRouter.ExtractionForecastField.Step?
        public var unit: String?

        public init(
            horizon: Int64,
            interval: OpenRouter.ExtractionForecastField.Interval,
            max: OpenRouter.ExtractionForecastField.Max,
            min: OpenRouter.ExtractionForecastField.Min,
            instructions: String? = nil,
            nullThreshold: Double? = nil,
            scale: OpenRouter.ExtractionForecastField.Scale? = nil,
            step: OpenRouter.ExtractionForecastField.Step? = nil,
            unit: String? = nil
        ) {
            self.horizon = horizon
            self.interval = interval
            self.max = max
            self.min = min
            self.instructions = instructions
            self.nullThreshold = nullThreshold
            self.scale = scale
            self.step = step
            self.unit = unit
            self.type = .forecast
        }

        private init(
            horizon: Int64,
            interval: OpenRouter.ExtractionForecastField.Interval,
            max: OpenRouter.ExtractionForecastField.Max,
            min: OpenRouter.ExtractionForecastField.Min,
            type: OpenRouter.ExtractionForecastField.TypeValue,
            instructions: String?,
            nullThreshold: Double?,
            scale: OpenRouter.ExtractionForecastField.Scale?,
            step: OpenRouter.ExtractionForecastField.Step?,
            unit: String?
        ) {
            self.horizon = horizon
            self.interval = interval
            self.max = max
            self.min = min
            self.type = type
            self.instructions = instructions
            self.nullThreshold = nullThreshold
            self.scale = scale
            self.step = step
            self.unit = unit
        }
    }
}

extension OpenRouter.ExtractionForecastField.Interval {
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

extension OpenRouter.ExtractionForecastField.Max {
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

extension OpenRouter.ExtractionForecastField.Min {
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

extension OpenRouter.ExtractionForecastField.Scale {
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

extension OpenRouter.ExtractionForecastField.Step {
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

extension OpenRouter.ExtractionForecastField.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionForecastField {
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

extension OpenRouter.ExtractionForecastField {
    public enum Max: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastField {
    public enum Min: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastField {
    public enum Scale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linear
        case log
        case other(String)
    }
}

extension OpenRouter.ExtractionForecastField {
    public enum Step: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case month(String)
        indirect case year(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forecast
    }
}
