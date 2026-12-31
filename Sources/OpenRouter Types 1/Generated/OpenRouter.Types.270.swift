public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicBashCodeExecutionToolResultError: Hashable, Sendable, JSON.Coded {
        public var errorCode: OpenRouter.AnthropicBashCodeExecutionToolResultError.ErrorCode
        public let type: OpenRouter.AnthropicBashCodeExecutionToolResultError.TypeValue

        public init(errorCode: OpenRouter.AnthropicBashCodeExecutionToolResultError.ErrorCode) {
            self.errorCode = errorCode
            self.type = .bashCodeExecutionToolResultError
        }

        private init(errorCode: OpenRouter.AnthropicBashCodeExecutionToolResultError.ErrorCode, type: OpenRouter.AnthropicBashCodeExecutionToolResultError.TypeValue) {
            self.errorCode = errorCode
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicBashCodeExecutionToolResultError.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_tool_input": .invalidToolInput
            case "unavailable": .unavailable
            case "too_many_requests": .tooManyRequests
            case "execution_time_exceeded": .executionTimeExceeded
            case "output_file_too_large": .outputFileTooLarge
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
        case .outputFileTooLarge: "output_file_too_large"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicBashCodeExecutionToolResultError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicBashCodeExecutionToolResultError {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidToolInput
        case unavailable
        case tooManyRequests
        case executionTimeExceeded
        case outputFileTooLarge
        case other(String)
    }
}

extension OpenRouter.AnthropicBashCodeExecutionToolResultError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bashCodeExecutionToolResultError = "bash_code_execution_tool_result_error"
    }
}
