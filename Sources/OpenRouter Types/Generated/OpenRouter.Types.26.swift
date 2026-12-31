public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesResult: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.ORAnthropicContentBlock]
        public var id: String
        public var model: String
        public let role: OpenRouter.MessagesResult.Role
        public let type: OpenRouter.MessagesResult.TypeValue
        public var usage: OpenRouter.MessagesResult.Usage
        public var container: OpenRouter.AnthropicContainer?
        public var inputTransformations: [OpenRouter.AnthropicInputTransformation]?
        public var stopDetails: OpenRouter.AnthropicRefusalStopDetails?
        public var stopReason: OpenRouter.MessagesResult.StopReason?
        public var stopSequence: String?
        public var contextManagement: OpenRouter.MessagesResult.ContextManagement?
        public var openrouterMetadata: OpenRouter.OpenRouterMetadata?
        public var provider: String?
        public var safeguardResults: [OpenRouter.AnthropicSafeguardResult]?

        @inline(never)
        public init(
            content: [OpenRouter.ORAnthropicContentBlock],
            id: String,
            model: String,
            usage: OpenRouter.MessagesResult.Usage,
            container: OpenRouter.AnthropicContainer? = nil,
            inputTransformations: [OpenRouter.AnthropicInputTransformation]? = nil,
            stopDetails: OpenRouter.AnthropicRefusalStopDetails? = nil,
            stopReason: OpenRouter.MessagesResult.StopReason? = nil,
            stopSequence: String? = nil,
            contextManagement: OpenRouter.MessagesResult.ContextManagement? = nil,
            openrouterMetadata: OpenRouter.OpenRouterMetadata? = nil,
            provider: String? = nil,
            safeguardResults: [OpenRouter.AnthropicSafeguardResult]? = nil
        ) {
            self.content = content
            self.id = id
            self.model = model
            self.usage = usage
            self.container = container
            self.inputTransformations = inputTransformations
            self.stopDetails = stopDetails
            self.stopReason = stopReason
            self.stopSequence = stopSequence
            self.contextManagement = contextManagement
            self.openrouterMetadata = openrouterMetadata
            self.provider = provider
            self.safeguardResults = safeguardResults
            self.role = .assistant
            self.type = .message
        }

        private init(
            content: [OpenRouter.ORAnthropicContentBlock],
            id: String,
            model: String,
            role: OpenRouter.MessagesResult.Role,
            type: OpenRouter.MessagesResult.TypeValue,
            usage: OpenRouter.MessagesResult.Usage,
            container: OpenRouter.AnthropicContainer?,
            inputTransformations: [OpenRouter.AnthropicInputTransformation]?,
            stopDetails: OpenRouter.AnthropicRefusalStopDetails?,
            stopReason: OpenRouter.MessagesResult.StopReason?,
            stopSequence: String?,
            contextManagement: OpenRouter.MessagesResult.ContextManagement?,
            openrouterMetadata: OpenRouter.OpenRouterMetadata?,
            provider: String?,
            safeguardResults: [OpenRouter.AnthropicSafeguardResult]?
        ) {
            self.content = content
            self.id = id
            self.model = model
            self.role = role
            self.type = type
            self.usage = usage
            self.container = container
            self.inputTransformations = inputTransformations
            self.stopDetails = stopDetails
            self.stopReason = stopReason
            self.stopSequence = stopSequence
            self.contextManagement = contextManagement
            self.openrouterMetadata = openrouterMetadata
            self.provider = provider
            self.safeguardResults = safeguardResults
        }
    }
}

extension OpenRouter.MessagesResult.Role {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesResult.StopReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "end_turn": .endTurn
            case "max_tokens": .maxTokens
            case "model_context_window_exceeded": .modelContextWindowExceeded
            case "stop_sequence": .stopSequence
            case "tool_use": .toolUse
            case "pause_turn": .pauseTurn
            case "refusal": .refusal
            case "compaction": .compaction
            case "schema_enforcement_failed": .schemaEnforcementFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endTurn: "end_turn"
        case .maxTokens: "max_tokens"
        case .modelContextWindowExceeded: "model_context_window_exceeded"
        case .stopSequence: "stop_sequence"
        case .toolUse: "tool_use"
        case .pauseTurn: "pause_turn"
        case .refusal: "refusal"
        case .compaction: "compaction"
        case .schemaEnforcementFailed: "schema_enforcement_failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesResult.Usage.Speed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fast": .fast
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fast: "fast"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesResult.Usage {
    public enum Speed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fast
        case standard
        case other(String)
    }
}

extension OpenRouter.MessagesResult.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeferredToolsDetails: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var turns: Int64

        public init(completionTokens: Int64, promptTokens: Int64, totalTokens: Int64, turns: Int64) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.turns = turns
        }
    }
}

extension OpenRouter.MessagesResult.ContextManagement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedEdits: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouter.MessagesResult {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenRouter.MessagesResult {
    public enum StopReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endTurn
        case maxTokens
        case modelContextWindowExceeded
        case stopSequence
        case toolUse
        case pauseTurn
        case refusal
        case compaction
        case schemaEnforcementFailed
        case other(String)
    }
}

extension OpenRouter.MessagesResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenRouter.MessagesResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var cacheCreation: OpenRouter.AnthropicCacheCreation?
        public var cacheCreationInputTokens: Int64?
        public var cacheReadInputTokens: Int64?
        public var inferenceGeo: String?
        public var outputTokensDetails: OpenRouter.AnthropicOutputTokensDetails?
        public var serverToolUse: OpenRouter.ORAnthropicServerToolUsage?
        public var serviceTier: String?
        public var iterations: [OpenRouter.AnthropicUsageIteration]?
        public var speed: OpenRouter.MessagesResult.Usage.Speed?
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var deferredToolsDetails: OpenRouter.MessagesResult.Usage.DeferredToolsDetails?
        public var isByok: Bool?

        public init(
            inputTokens: Int64,
            outputTokens: Int64,
            cacheCreation: OpenRouter.AnthropicCacheCreation? = nil,
            cacheCreationInputTokens: Int64? = nil,
            cacheReadInputTokens: Int64? = nil,
            inferenceGeo: String? = nil,
            outputTokensDetails: OpenRouter.AnthropicOutputTokensDetails? = nil,
            serverToolUse: OpenRouter.ORAnthropicServerToolUsage? = nil,
            serviceTier: String? = nil,
            iterations: [OpenRouter.AnthropicUsageIteration]? = nil,
            speed: OpenRouter.MessagesResult.Usage.Speed? = nil,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            deferredToolsDetails: OpenRouter.MessagesResult.Usage.DeferredToolsDetails? = nil,
            isByok: Bool? = nil
        ) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.inferenceGeo = inferenceGeo
            self.outputTokensDetails = outputTokensDetails
            self.serverToolUse = serverToolUse
            self.serviceTier = serviceTier
            self.iterations = iterations
            self.speed = speed
            self.cost = cost
            self.costDetails = costDetails
            self.deferredToolsDetails = deferredToolsDetails
            self.isByok = isByok
        }
    }
}

extension OpenRouter.MessagesResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextManagement: Hashable, Sendable, JSON.Coded {
        public var appliedEdits: [OpenRouter.MessagesResult.ContextManagement.AppliedEdits]

        public init(appliedEdits: [OpenRouter.MessagesResult.ContextManagement.AppliedEdits]) {
            self.appliedEdits = appliedEdits
        }
    }
}
