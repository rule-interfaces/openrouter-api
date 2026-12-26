public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionForecastStep: Hashable, Sendable, JSON.Coded {
        public var mean: OpenRouter.ExtractionForecastStep.Mean?
        public var median: OpenRouter.ExtractionForecastStep.Median?
        public var pAbove: Double?
        public var pBelow: Double?
        public var p10: OpenRouter.ExtractionForecastStep.P10?
        public var p90: OpenRouter.ExtractionForecastStep.P90?
        public var quantiles: [OpenRouter.ExtractionForecastStep.Quantiles]?
        public var value: OpenRouter.ExtractionForecastStep.Value?

        public init(
            mean: OpenRouter.ExtractionForecastStep.Mean? = nil,
            median: OpenRouter.ExtractionForecastStep.Median? = nil,
            pAbove: Double? = nil,
            pBelow: Double? = nil,
            p10: OpenRouter.ExtractionForecastStep.P10? = nil,
            p90: OpenRouter.ExtractionForecastStep.P90? = nil,
            quantiles: [OpenRouter.ExtractionForecastStep.Quantiles]? = nil,
            value: OpenRouter.ExtractionForecastStep.Value? = nil
        ) {
            self.mean = mean
            self.median = median
            self.pAbove = pAbove
            self.pBelow = pBelow
            self.p10 = p10
            self.p90 = p90
            self.quantiles = quantiles
            self.value = value
        }
    }
}

extension OpenRouter.ExtractionForecastStep.Mean {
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

extension OpenRouter.ExtractionForecastStep.Median {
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

extension OpenRouter.ExtractionForecastStep.P10 {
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

extension OpenRouter.ExtractionForecastStep.P90 {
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

extension OpenRouter.ExtractionForecastStep.Quantiles {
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

extension OpenRouter.ExtractionForecastStep.Value {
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

extension OpenRouter.ExtractionForecastStep {
    public enum Mean: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastStep {
    public enum Median: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastStep {
    public enum P10: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastStep {
    public enum P90: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastStep {
    public enum Quantiles: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionForecastStep {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
