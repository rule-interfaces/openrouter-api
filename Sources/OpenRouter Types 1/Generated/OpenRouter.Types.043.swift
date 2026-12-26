public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1ExtractEstimateQuestion: Hashable, Sendable, JSON.Coded {
        public var criteria: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria
        public let type: OpenRouter.DecisionsV1ExtractEstimateQuestion.TypeValue
        public var instructions: String?

        public init(criteria: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria, instructions: String? = nil) {
            self.criteria = criteria
            self.instructions = instructions
            self.type = .extractEstimate
        }

        private init(criteria: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria, type: OpenRouter.DecisionsV1ExtractEstimateQuestion.TypeValue, instructions: String?) {
            self.criteria = criteria
            self.type = type
            self.instructions = instructions
        }
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Max {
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

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Min {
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

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Scale {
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

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Step {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString && [.string("month")].contains(json) { return .month(try String.coder.parse(json: json)) }
                if json.isString && [.string("year")].contains(json) { return .year(try String.coder.parse(json: json)) }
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

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria {
    public enum Max: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria {
    public enum Min: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria {
    public enum Scale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linear
        case log
        case other(String)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria {
    public enum Step: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case month(String)
        indirect case year(String)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsV1ExtractEstimateQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var max: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Max
        public var min: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Min
        public var nullThreshold: Double?
        public var scale: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Scale?
        public var step: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Step?
        public var unit: String?

        public init(
            max: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Max,
            min: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Min,
            nullThreshold: Double? = nil,
            scale: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Scale? = nil,
            step: OpenRouter.DecisionsV1ExtractEstimateQuestion.Criteria.Step? = nil,
            unit: String? = nil
        ) {
            self.max = max
            self.min = min
            self.nullThreshold = nullThreshold
            self.scale = scale
            self.step = step
            self.unit = unit
        }
    }
}

extension OpenRouter.DecisionsV1ExtractEstimateQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case extractEstimate = "extract_estimate"
    }
}
