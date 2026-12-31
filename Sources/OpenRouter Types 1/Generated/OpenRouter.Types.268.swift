public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicWebFetchToolResultError: Hashable, Sendable, JSON.Coded {
        public var errorCode: OpenRouter.AnthropicWebFetchToolResultError.ErrorCode
        public let type: OpenRouter.AnthropicWebFetchToolResultError.TypeValue

        public init(errorCode: OpenRouter.AnthropicWebFetchToolResultError.ErrorCode) {
            self.errorCode = errorCode
            self.type = .webFetchToolResultError
        }

        private init(errorCode: OpenRouter.AnthropicWebFetchToolResultError.ErrorCode, type: OpenRouter.AnthropicWebFetchToolResultError.TypeValue) {
            self.errorCode = errorCode
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicWebFetchToolResultError.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content_too_large": .contentTooLarge
            case "invalid_tool_input": .invalidToolInput
            case "url_too_long": .urlTooLong
            case "url_not_allowed": .urlNotAllowed
            case "url_not_in_prior_context": .urlNotInPriorContext
            case "url_not_accessible": .urlNotAccessible
            case "unsupported_content_type": .unsupportedContentType
            case "too_many_requests": .tooManyRequests
            case "max_uses_exceeded": .maxUsesExceeded
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentTooLarge: "content_too_large"
        case .invalidToolInput: "invalid_tool_input"
        case .urlTooLong: "url_too_long"
        case .urlNotAllowed: "url_not_allowed"
        case .urlNotInPriorContext: "url_not_in_prior_context"
        case .urlNotAccessible: "url_not_accessible"
        case .unsupportedContentType: "unsupported_content_type"
        case .tooManyRequests: "too_many_requests"
        case .maxUsesExceeded: "max_uses_exceeded"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicWebFetchToolResultError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicWebFetchToolResultError {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentTooLarge
        case invalidToolInput
        case urlTooLong
        case urlNotAllowed
        case urlNotInPriorContext
        case urlNotAccessible
        case unsupportedContentType
        case tooManyRequests
        case maxUsesExceeded
        case unavailable
        case other(String)
    }
}

extension OpenRouter.AnthropicWebFetchToolResultError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webFetchToolResultError = "web_fetch_tool_result_error"
    }
}
