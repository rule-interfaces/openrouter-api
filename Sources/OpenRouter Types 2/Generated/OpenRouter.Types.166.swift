public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterDescriptor: Hashable, Sendable, JSON.Coded {
        public var type: OpenRouter.ParameterDescriptor.TypeValue
        public var `default`: OpenRouter.ParameterDescriptor.Default?
        public var items: OpenRouter.Indirect<OpenRouter.ParameterDescriptor>?
        public var max: Double?
        public var maxItems: Int64?
        public var min: Double?
        public var properties: [String: OpenRouter.ParameterDescriptor]?
        public var unit: OpenRouter.ParameterDescriptor.Unit?
        public var values: [OpenRouter.ParameterDescriptor.Values]?

        public init(
            type: OpenRouter.ParameterDescriptor.TypeValue,
            default: OpenRouter.ParameterDescriptor.Default? = nil,
            items: OpenRouter.Indirect<OpenRouter.ParameterDescriptor>? = nil,
            max: Double? = nil,
            maxItems: Int64? = nil,
            min: Double? = nil,
            properties: [String: OpenRouter.ParameterDescriptor]? = nil,
            unit: OpenRouter.ParameterDescriptor.Unit? = nil,
            values: [OpenRouter.ParameterDescriptor.Values]? = nil
        ) {
            self.type = type
            self.`default` = `default`
            self.items = items
            self.max = max
            self.maxItems = maxItems
            self.min = min
            self.properties = properties
            self.unit = unit
            self.values = values
        }
    }
}

extension OpenRouter.ParameterDescriptor.Default {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ParameterDescriptor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "range": .range
            case "integer": .integer
            case "boolean": .boolean
            case "enum": .`enum`
            case "array": .array
            case "object": .object
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .range: "range"
        case .integer: "integer"
        case .boolean: "boolean"
        case .`enum`: "enum"
        case .array: "array"
        case .object: "object"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ParameterDescriptor.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ParameterDescriptor.Values {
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

extension OpenRouter.ParameterDescriptor {
    public enum Default: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension OpenRouter.ParameterDescriptor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case range
        case integer
        case boolean
        case `enum`
        case array
        case object
        case unknown
        case other(String)
    }
}

extension OpenRouter.ParameterDescriptor {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ParameterDescriptor {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
