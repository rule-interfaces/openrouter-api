public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolSearchToolBm25: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouter.AnthropicToolSearchToolBm25.Name
        public var type: OpenRouter.AnthropicToolSearchToolBm25.TypeValue
        public var allowedCallers: [OpenRouter.AnthropicToolSearchToolBm25.AllowedCallers]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var deferLoading: Bool?
        public var strict: Bool?

        public init(
            type: OpenRouter.AnthropicToolSearchToolBm25.TypeValue,
            allowedCallers: [OpenRouter.AnthropicToolSearchToolBm25.AllowedCallers]? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            deferLoading: Bool? = nil,
            strict: Bool? = nil
        ) {
            self.type = type
            self.allowedCallers = allowedCallers
            self.cacheControl = cacheControl
            self.deferLoading = deferLoading
            self.strict = strict
            self.name = .toolSearchToolBm25
        }

        private init(
            name: OpenRouter.AnthropicToolSearchToolBm25.Name,
            type: OpenRouter.AnthropicToolSearchToolBm25.TypeValue,
            allowedCallers: [OpenRouter.AnthropicToolSearchToolBm25.AllowedCallers]?,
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

extension OpenRouter.AnthropicToolSearchToolBm25.AllowedCallers {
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

extension OpenRouter.AnthropicToolSearchToolBm25.Name {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolSearchToolBm25.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool_search_tool_bm25_20251119": .toolSearchToolBm2520251119
            case "tool_search_tool_bm25": .toolSearchToolBm25
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolSearchToolBm2520251119: "tool_search_tool_bm25_20251119"
        case .toolSearchToolBm25: "tool_search_tool_bm25"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicToolSearchToolBm25 {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case codeExecution20250825
        case codeExecution20260120
        case other(String)
    }
}

extension OpenRouter.AnthropicToolSearchToolBm25 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchToolBm25 = "tool_search_tool_bm25"
    }
}

extension OpenRouter.AnthropicToolSearchToolBm25 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolSearchToolBm2520251119
        case toolSearchToolBm25
        case other(String)
    }
}
