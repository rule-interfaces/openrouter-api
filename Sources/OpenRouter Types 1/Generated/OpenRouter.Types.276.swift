public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolSearchResultError: Hashable, Sendable, JSON.Coded {
        public var errorCode: OpenRouter.AnthropicToolSearchResultError.ErrorCode
        public let type: OpenRouter.AnthropicToolSearchResultError.TypeValue
        public var errorMessage: String?

        public init(errorCode: OpenRouter.AnthropicToolSearchResultError.ErrorCode, errorMessage: String? = nil) {
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.type = .toolSearchToolResultError
        }

        private init(errorCode: OpenRouter.AnthropicToolSearchResultError.ErrorCode, type: OpenRouter.AnthropicToolSearchResultError.TypeValue, errorMessage: String?) {
            self.errorCode = errorCode
            self.type = type
            self.errorMessage = errorMessage
        }
    }
}

extension OpenRouter.AnthropicToolSearchResultError.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_tool_input": .invalidToolInput
            case "unavailable": .unavailable
            case "too_many_requests": .tooManyRequests
            case "execution_time_exceeded": .executionTimeExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidToolInput: "invalid_tool_input"
        case .unavailable: "unavailable"
        case .tooManyRequests: "too_many_requests"
        case .executionTimeExceeded: "execution_time_exceeded"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicToolSearchResultError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolSearchResultError {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidToolInput
        case unavailable
        case tooManyRequests
        case executionTimeExceeded
        case other(String)
    }
}

extension OpenRouter.AnthropicToolSearchResultError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchToolResultError = "tool_search_tool_result_error"
    }
}
