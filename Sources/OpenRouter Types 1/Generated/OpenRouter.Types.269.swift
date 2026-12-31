public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCodeExecutionToolResultError: Hashable, Sendable, JSON.Coded {
        public var errorCode: OpenRouter.AnthropicCodeExecutionToolResultError.ErrorCode
        public let type: OpenRouter.AnthropicCodeExecutionToolResultError.TypeValue

        public init(errorCode: OpenRouter.AnthropicCodeExecutionToolResultError.ErrorCode) {
            self.errorCode = errorCode
            self.type = .codeExecutionToolResultError
        }

        private init(errorCode: OpenRouter.AnthropicCodeExecutionToolResultError.ErrorCode, type: OpenRouter.AnthropicCodeExecutionToolResultError.TypeValue) {
            self.errorCode = errorCode
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicCodeExecutionToolResultError.ErrorCode {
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

extension OpenRouter.AnthropicCodeExecutionToolResultError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCodeExecutionToolResultError {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidToolInput
        case unavailable
        case tooManyRequests
        case executionTimeExceeded
        case other(String)
    }
}

extension OpenRouter.AnthropicCodeExecutionToolResultError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeExecutionToolResultError = "code_execution_tool_result_error"
    }
}
