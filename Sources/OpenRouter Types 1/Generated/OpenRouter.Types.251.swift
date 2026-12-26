public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicWebSearchToolResultError: Hashable, Sendable, JSON.Coded {
        public var errorCode: OpenRouter.AnthropicWebSearchToolResultError.ErrorCode
        public let type: OpenRouter.AnthropicWebSearchToolResultError.TypeValue

        public init(errorCode: OpenRouter.AnthropicWebSearchToolResultError.ErrorCode) {
            self.errorCode = errorCode
            self.type = .webSearchToolResultError
        }

        private init(errorCode: OpenRouter.AnthropicWebSearchToolResultError.ErrorCode, type: OpenRouter.AnthropicWebSearchToolResultError.TypeValue) {
            self.errorCode = errorCode
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicWebSearchToolResultError.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_tool_input": .invalidToolInput
            case "unavailable": .unavailable
            case "max_uses_exceeded": .maxUsesExceeded
            case "too_many_requests": .tooManyRequests
            case "query_too_long": .queryTooLong
            case "request_too_large": .requestTooLarge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidToolInput: "invalid_tool_input"
        case .unavailable: "unavailable"
        case .maxUsesExceeded: "max_uses_exceeded"
        case .tooManyRequests: "too_many_requests"
        case .queryTooLong: "query_too_long"
        case .requestTooLarge: "request_too_large"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicWebSearchToolResultError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicWebSearchToolResultError {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidToolInput
        case unavailable
        case maxUsesExceeded
        case tooManyRequests
        case queryTooLong
        case requestTooLarge
        case other(String)
    }
}

extension OpenRouter.AnthropicWebSearchToolResultError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchToolResultError = "web_search_tool_result_error"
    }
}
