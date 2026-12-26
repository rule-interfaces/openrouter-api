public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatStreamChoice: Hashable, Sendable, JSON.Coded {
        public var delta: OpenRouter.ChatStreamDelta
        public var index: Int64
        public var finishReason: OpenRouter.ChatStreamChoice.FinishReason?
        public var logprobs: OpenRouter.ChatTokenLogprobs?

        public init(delta: OpenRouter.ChatStreamDelta, index: Int64, finishReason: OpenRouter.ChatStreamChoice.FinishReason? = nil, logprobs: OpenRouter.ChatTokenLogprobs? = nil) {
            self.delta = delta
            self.index = index
            self.finishReason = finishReason
            self.logprobs = logprobs
        }
    }
}

extension OpenRouter.ChatStreamChoice.FinishReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool_calls": .toolCalls
            case "stop": .stop
            case "length": .length
            case "content_filter": .contentFilter
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolCalls: "tool_calls"
        case .stop: "stop"
        case .length: "length"
        case .contentFilter: "content_filter"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ChatStreamChoice {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolCalls
        case stop
        case length
        case contentFilter
        case error
        case other(String)
    }
}
