public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.FusionPlugin.Id
        public var analysisModels: [String]?
        public var enabled: Bool?
        public var maxToolCalls: Int64?
        public var model: String?
        public var preset: OpenRouter.FusionPlugin.Preset?
        public var tools: [OpenRouter.FusionPlugin.Tools]?

        public init(
            analysisModels: [String]? = nil,
            enabled: Bool? = nil,
            maxToolCalls: Int64? = nil,
            model: String? = nil,
            preset: OpenRouter.FusionPlugin.Preset? = nil,
            tools: [OpenRouter.FusionPlugin.Tools]? = nil
        ) {
            self.analysisModels = analysisModels
            self.enabled = enabled
            self.maxToolCalls = maxToolCalls
            self.model = model
            self.preset = preset
            self.tools = tools
            self.id = .fusion
        }

        private init(
            id: OpenRouter.FusionPlugin.Id,
            analysisModels: [String]?,
            enabled: Bool?,
            maxToolCalls: Int64?,
            model: String?,
            preset: OpenRouter.FusionPlugin.Preset?,
            tools: [OpenRouter.FusionPlugin.Tools]?
        ) {
            self.id = id
            self.analysisModels = analysisModels
            self.enabled = enabled
            self.maxToolCalls = maxToolCalls
            self.model = model
            self.preset = preset
            self.tools = tools
        }
    }
}

extension OpenRouter.FusionPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.FusionPlugin.Preset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "general-high": .generalHigh
            case "general-budget": .generalBudget
            case "general-fast": .generalFast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generalHigh: "general-high"
        case .generalBudget: "general-budget"
        case .generalFast: "general-fast"
        case .other(let value): value
        }
    }
}

extension OpenRouter.FusionPlugin.Tools.Parameters.List {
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

extension OpenRouter.FusionPlugin.Tools.Parameters.Object {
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

extension OpenRouter.FusionPlugin.Tools.Parameters {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.Optional(OpenRouter.FusionPlugin.Tools.Parameters.List.coder)).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Optional(OpenRouter.FusionPlugin.Tools.Parameters.Object.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(JSON.Optional(OpenRouter.FusionPlugin.Tools.Parameters.List.coder)).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Optional(OpenRouter.FusionPlugin.Tools.Parameters.Object.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.FusionPlugin.Tools.Parameters {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension OpenRouter.FusionPlugin.Tools.Parameters {
    public enum Object: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension OpenRouter.FusionPlugin.Tools {
    public enum Parameters: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([OpenRouter.FusionPlugin.Tools.Parameters.List?])
        indirect case object([String: OpenRouter.FusionPlugin.Tools.Parameters.Object?])
        case other(JSON)
    }
}

extension OpenRouter.FusionPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fusion
    }
}

extension OpenRouter.FusionPlugin {
    public enum Preset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generalHigh
        case generalBudget
        case generalFast
        case other(String)
    }
}

extension OpenRouter.FusionPlugin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var parameters: [String: OpenRouter.FusionPlugin.Tools.Parameters?]?

        public init(type: String, parameters: [String: OpenRouter.FusionPlugin.Tools.Parameters?]? = nil) {
            self.type = type
            self.parameters = parameters
        }
    }
}
