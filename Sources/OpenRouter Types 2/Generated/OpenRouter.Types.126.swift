public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceFunctionTool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.NamespaceFunctionTool.TypeValue
        public var allowedCallers: [OpenRouter.NamespaceFunctionTool.AllowedCallers]?
        public var async: Bool?
        public var deferLoading: Bool?
        public var description: String?
        public var outputSchema: JSON?
        public var parameters: JSON?
        public var strict: Bool?

        public init(
            name: String,
            allowedCallers: [OpenRouter.NamespaceFunctionTool.AllowedCallers]? = nil,
            async: Bool? = nil,
            deferLoading: Bool? = nil,
            description: String? = nil,
            outputSchema: JSON? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil
        ) {
            self.name = name
            self.allowedCallers = allowedCallers
            self.async = async
            self.deferLoading = deferLoading
            self.description = description
            self.outputSchema = outputSchema
            self.parameters = parameters
            self.strict = strict
            self.type = .function
        }

        private init(
            name: String,
            type: OpenRouter.NamespaceFunctionTool.TypeValue,
            allowedCallers: [OpenRouter.NamespaceFunctionTool.AllowedCallers]?,
            async: Bool?,
            deferLoading: Bool?,
            description: String?,
            outputSchema: JSON?,
            parameters: JSON?,
            strict: Bool?
        ) {
            self.name = name
            self.type = type
            self.allowedCallers = allowedCallers
            self.async = async
            self.deferLoading = deferLoading
            self.description = description
            self.outputSchema = outputSchema
            self.parameters = parameters
            self.strict = strict
        }
    }
}

extension OpenRouter.NamespaceFunctionTool.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenRouter.NamespaceFunctionTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.NamespaceFunctionTool {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}

extension OpenRouter.NamespaceFunctionTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
