public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: OpenRouter.MessagesDeltaEvent.Delta
        public let type: OpenRouter.MessagesDeltaEvent.TypeValue
        public var usage: OpenRouter.MessagesDeltaEvent.Usage

        public init(delta: OpenRouter.MessagesDeltaEvent.Delta, usage: OpenRouter.MessagesDeltaEvent.Usage) {
            self.delta = delta
            self.usage = usage
            self.type = .messageDelta
        }

        private init(delta: OpenRouter.MessagesDeltaEvent.Delta, type: OpenRouter.MessagesDeltaEvent.TypeValue, usage: OpenRouter.MessagesDeltaEvent.Usage) {
            self.delta = delta
            self.type = type
            self.usage = usage
        }
    }
}

extension OpenRouter.MessagesDeltaEvent.Delta.StopReason {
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

extension OpenRouter.MessagesDeltaEvent.Delta {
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

extension OpenRouter.MessagesDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesDeltaEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delta: Hashable, Sendable, JSON.Coded {
        public var container: OpenRouter.AnthropicContainer?
        public var safeguardResults: [OpenRouter.AnthropicSafeguardResult]?
        public var stopDetails: OpenRouter.AnthropicRefusalStopDetails?
        public var stopReason: OpenRouter.MessagesDeltaEvent.Delta.StopReason?
        public var stopSequence: String?

        public init(
            container: OpenRouter.AnthropicContainer? = nil,
            safeguardResults: [OpenRouter.AnthropicSafeguardResult]? = nil,
            stopDetails: OpenRouter.AnthropicRefusalStopDetails? = nil,
            stopReason: OpenRouter.MessagesDeltaEvent.Delta.StopReason? = nil,
            stopSequence: String? = nil
        ) {
            self.container = container
            self.safeguardResults = safeguardResults
            self.stopDetails = stopDetails
            self.stopReason = stopReason
            self.stopSequence = stopSequence
        }
    }
}

extension OpenRouter.MessagesDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case messageDelta = "message_delta"
    }
}

extension OpenRouter.MessagesDeltaEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var outputTokens: Int64
        public var cacheCreation: OpenRouter.AnthropicCacheCreation?
        public var cacheCreationInputTokens: Int64?
        public var cacheReadInputTokens: Int64?
        public var inputTokens: Int64?
        public var iterations: [OpenRouter.AnthropicUsageIteration]?
        public var outputTokensDetails: OpenRouter.AnthropicOutputTokensDetails?
        public var serverToolUse: OpenRouter.ORAnthropicServerToolUsage?

        public init(
            outputTokens: Int64,
            cacheCreation: OpenRouter.AnthropicCacheCreation? = nil,
            cacheCreationInputTokens: Int64? = nil,
            cacheReadInputTokens: Int64? = nil,
            inputTokens: Int64? = nil,
            iterations: [OpenRouter.AnthropicUsageIteration]? = nil,
            outputTokensDetails: OpenRouter.AnthropicOutputTokensDetails? = nil,
            serverToolUse: OpenRouter.ORAnthropicServerToolUsage? = nil
        ) {
            self.outputTokens = outputTokens
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.inputTokens = inputTokens
            self.iterations = iterations
            self.outputTokensDetails = outputTokensDetails
            self.serverToolUse = serverToolUse
        }
    }
}
