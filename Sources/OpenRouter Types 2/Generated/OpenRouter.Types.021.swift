public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolSearchToolRegex: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouter.AnthropicToolSearchToolRegex.Name
        public var type: OpenRouter.AnthropicToolSearchToolRegex.TypeValue
        public var allowedCallers: [OpenRouter.AnthropicToolSearchToolRegex.AllowedCallers]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var deferLoading: Bool?
        public var strict: Bool?

        public init(
            type: OpenRouter.AnthropicToolSearchToolRegex.TypeValue,
            allowedCallers: [OpenRouter.AnthropicToolSearchToolRegex.AllowedCallers]? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            deferLoading: Bool? = nil,
            strict: Bool? = nil
        ) {
            self.type = type
            self.allowedCallers = allowedCallers
            self.cacheControl = cacheControl
            self.deferLoading = deferLoading
            self.strict = strict
            self.name = .toolSearchToolRegex
        }

        private init(
            name: OpenRouter.AnthropicToolSearchToolRegex.Name,
            type: OpenRouter.AnthropicToolSearchToolRegex.TypeValue,
            allowedCallers: [OpenRouter.AnthropicToolSearchToolRegex.AllowedCallers]?,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            deferLoading: Bool?,
            strict: Bool?
        ) {
            self.name = name
            self.type = type
            self.allowedCallers = allowedCallers
            self.cacheControl = cacheControl
            self.deferLoading = deferLoading
            self.strict = strict
        }
    }
}

extension OpenRouter.AnthropicToolSearchToolRegex.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "code_execution_20250825": .codeExecution20250825
            case "code_execution_20260120": .codeExecution20260120
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .codeExecution20250825: "code_execution_20250825"
        case .codeExecution20260120: "code_execution_20260120"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicToolSearchToolRegex.Name {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolSearchToolRegex.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool_search_tool_regex_20251119": .toolSearchToolRegex20251119
            case "tool_search_tool_regex": .toolSearchToolRegex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolSearchToolRegex20251119: "tool_search_tool_regex_20251119"
        case .toolSearchToolRegex: "tool_search_tool_regex"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicToolSearchToolRegex {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case codeExecution20250825
        case codeExecution20260120
        case other(String)
    }
}

extension OpenRouter.AnthropicToolSearchToolRegex {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchToolRegex = "tool_search_tool_regex"
    }
}

extension OpenRouter.AnthropicToolSearchToolRegex {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolSearchToolRegex20251119
        case toolSearchToolRegex
        case other(String)
    }
}
