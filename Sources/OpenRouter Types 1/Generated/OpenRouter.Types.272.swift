public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicTextEditorCodeExecutionToolResultError: Hashable, Sendable, JSON.Coded {
        public var errorCode: OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.ErrorCode
        public let type: OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.TypeValue
        public var errorMessage: String?

        public init(errorCode: OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.ErrorCode, errorMessage: String? = nil) {
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.type = .textEditorCodeExecutionToolResultError
        }

        private init(
            errorCode: OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.ErrorCode,
            type: OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.TypeValue,
            errorMessage: String?
        ) {
            self.errorCode = errorCode
            self.type = type
            self.errorMessage = errorMessage
        }
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_tool_input": .invalidToolInput
            case "unavailable": .unavailable
            case "too_many_requests": .tooManyRequests
            case "execution_time_exceeded": .executionTimeExceeded
            case "file_not_found": .fileNotFound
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
        case .fileNotFound: "file_not_found"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionToolResultError {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidToolInput
        case unavailable
        case tooManyRequests
        case executionTimeExceeded
        case fileNotFound
        case other(String)
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionToolResultError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textEditorCodeExecutionToolResultError = "text_editor_code_execution_tool_result_error"
    }
}
