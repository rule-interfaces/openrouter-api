public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionEstimateField: Hashable, Sendable, JSON.Coded {
        public var max: OpenRouter.ExtractionEstimateField.Max
        public var min: OpenRouter.ExtractionEstimateField.Min
        public let type: OpenRouter.ExtractionEstimateField.TypeValue
        public var instructions: String?
        public var nullThreshold: Double?
        public var scale: OpenRouter.ExtractionEstimateField.Scale?
        public var step: OpenRouter.ExtractionEstimateField.Step?
        public var unit: String?

        public init(
            max: OpenRouter.ExtractionEstimateField.Max,
            min: OpenRouter.ExtractionEstimateField.Min,
            instructions: String? = nil,
            nullThreshold: Double? = nil,
            scale: OpenRouter.ExtractionEstimateField.Scale? = nil,
            step: OpenRouter.ExtractionEstimateField.Step? = nil,
            unit: String? = nil
        ) {
            self.max = max
            self.min = min
            self.instructions = instructions
            self.nullThreshold = nullThreshold
            self.scale = scale
            self.step = step
            self.unit = unit
            self.type = .estimate
        }

        private init(
            max: OpenRouter.ExtractionEstimateField.Max,
            min: OpenRouter.ExtractionEstimateField.Min,
            type: OpenRouter.ExtractionEstimateField.TypeValue,
            instructions: String?,
            nullThreshold: Double?,
            scale: OpenRouter.ExtractionEstimateField.Scale?,
            step: OpenRouter.ExtractionEstimateField.Step?,
            unit: String?
        ) {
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

extension OpenRouter.ExtractionEstimateField.Max {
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

extension OpenRouter.ExtractionEstimateField.Min {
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

extension OpenRouter.ExtractionEstimateField.Scale {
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

extension OpenRouter.ExtractionEstimateField.Step {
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

extension OpenRouter.ExtractionEstimateField.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionEstimateField {
    public enum Max: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateField {
    public enum Min: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateField {
    public enum Scale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linear
        case log
        case other(String)
    }
}

extension OpenRouter.ExtractionEstimateField {
    public enum Step: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case month(String)
        indirect case year(String)
        case other(JSON)
    }
}

extension OpenRouter.ExtractionEstimateField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case estimate
    }
}
