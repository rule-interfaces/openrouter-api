public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var analysisModels: [String]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var maxCompletionTokens: Int64?
        public var maxToolCalls: Int64?
        public var model: String?
        public var reasoning: OpenRouter.FusionServerToolConfig.Reasoning?
        public var temperature: Double?
        public var tools: [OpenRouter.FusionServerToolConfig.Tools]?

        public init(
            analysisModels: [String]? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            maxCompletionTokens: Int64? = nil,
            maxToolCalls: Int64? = nil,
            model: String? = nil,
            reasoning: OpenRouter.FusionServerToolConfig.Reasoning? = nil,
            temperature: Double? = nil,
            tools: [OpenRouter.FusionServerToolConfig.Tools]? = nil
        ) {
            self.analysisModels = analysisModels
            self.cacheControl = cacheControl
            self.maxCompletionTokens = maxCompletionTokens
            self.maxToolCalls = maxToolCalls
            self.model = model
            self.reasoning = reasoning
            self.temperature = temperature
            self.tools = tools
        }
    }
}

extension OpenRouter.FusionServerToolConfig.Reasoning.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max": .max
            case "xhigh": .xhigh
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "minimal": .minimal
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "max"
        case .xhigh: "xhigh"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .minimal: "minimal"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenRouter.FusionServerToolConfig.Reasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case xhigh
        case high
        case medium
        case low
        case minimal
        case none
        case other(String)
    }
}

extension OpenRouter.FusionServerToolConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var effort: OpenRouter.FusionServerToolConfig.Reasoning.Effort?
        public var maxTokens: Int64?

        public init(effort: OpenRouter.FusionServerToolConfig.Reasoning.Effort? = nil, maxTokens: Int64? = nil) {
            self.effort = effort
            self.maxTokens = maxTokens
        }
    }
}

extension OpenRouter.FusionServerToolConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var parameters: JSON?

        public init(type: String, parameters: JSON? = nil) {
            self.type = type
            self.parameters = parameters
        }
    }
}
