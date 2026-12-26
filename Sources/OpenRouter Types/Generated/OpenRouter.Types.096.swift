public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesErrorEvent: Hashable, Sendable, JSON.Coded {
        public var error: OpenRouter.MessagesErrorEvent.Error
        public let type: OpenRouter.MessagesErrorEvent.TypeValue
        public var openrouterMetadata: OpenRouter.OpenRouterMetadata?

        public init(error: OpenRouter.MessagesErrorEvent.Error, openrouterMetadata: OpenRouter.OpenRouterMetadata? = nil) {
            self.error = error
            self.openrouterMetadata = openrouterMetadata
            self.type = .error
        }

        private init(error: OpenRouter.MessagesErrorEvent.Error, type: OpenRouter.MessagesErrorEvent.TypeValue, openrouterMetadata: OpenRouter.OpenRouterMetadata?) {
            self.error = error
            self.type = type
            self.openrouterMetadata = openrouterMetadata
        }
    }
}

extension OpenRouter.MessagesErrorEvent.Error.ErrorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "context_length_exceeded": .contextLengthExceeded
            case "max_tokens_exceeded": .maxTokensExceeded
            case "token_limit_exceeded": .tokenLimitExceeded
            case "string_too_long": .stringTooLong
            case "authentication": .authentication
            case "permission_denied": .permissionDenied
            case "payment_required": .paymentRequired
            case "rate_limit_exceeded": .rateLimitExceeded
            case "provider_overloaded": .providerOverloaded
            case "provider_unavailable": .providerUnavailable
            case "invalid_request": .invalidRequest
            case "invalid_prompt": .invalidPrompt
            case "not_found": .notFound
            case "precondition_failed": .preconditionFailed
            case "payload_too_large": .payloadTooLarge
            case "unprocessable": .unprocessable
            case "content_policy_violation": .contentPolicyViolation
            case "refusal": .refusal
            case "invalid_image": .invalidImage
            case "image_too_large": .imageTooLarge
            case "image_too_small": .imageTooSmall
            case "unsupported_image_format": .unsupportedImageFormat
            case "image_not_found": .imageNotFound
            case "image_download_failed": .imageDownloadFailed
            case "server": .server
            case "timeout": .timeout
            case "unmapped": .unmapped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contextLengthExceeded: "context_length_exceeded"
        case .maxTokensExceeded: "max_tokens_exceeded"
        case .tokenLimitExceeded: "token_limit_exceeded"
        case .stringTooLong: "string_too_long"
        case .authentication: "authentication"
        case .permissionDenied: "permission_denied"
        case .paymentRequired: "payment_required"
        case .rateLimitExceeded: "rate_limit_exceeded"
        case .providerOverloaded: "provider_overloaded"
        case .providerUnavailable: "provider_unavailable"
        case .invalidRequest: "invalid_request"
        case .invalidPrompt: "invalid_prompt"
        case .notFound: "not_found"
        case .preconditionFailed: "precondition_failed"
        case .payloadTooLarge: "payload_too_large"
        case .unprocessable: "unprocessable"
        case .contentPolicyViolation: "content_policy_violation"
        case .refusal: "refusal"
        case .invalidImage: "invalid_image"
        case .imageTooLarge: "image_too_large"
        case .imageTooSmall: "image_too_small"
        case .unsupportedImageFormat: "unsupported_image_format"
        case .imageNotFound: "image_not_found"
        case .imageDownloadFailed: "image_download_failed"
        case .server: "server"
        case .timeout: "timeout"
        case .unmapped: "unmapped"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesErrorEvent.Error {
    public enum ErrorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contextLengthExceeded
        case maxTokensExceeded
        case tokenLimitExceeded
        case stringTooLong
        case authentication
        case permissionDenied
        case paymentRequired
        case rateLimitExceeded
        case providerOverloaded
        case providerUnavailable
        case invalidRequest
        case invalidPrompt
        case notFound
        case preconditionFailed
        case payloadTooLarge
        case unprocessable
        case contentPolicyViolation
        case refusal
        case invalidImage
        case imageTooLarge
        case imageTooSmall
        case unsupportedImageFormat
        case imageNotFound
        case imageDownloadFailed
        case server
        case timeout
        case unmapped
        case other(String)
    }
}

extension OpenRouter.MessagesErrorEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesErrorEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var type: String
        public var errorType: OpenRouter.MessagesErrorEvent.Error.ErrorType?

        public init(message: String, type: String, errorType: OpenRouter.MessagesErrorEvent.Error.ErrorType? = nil) {
            self.message = message
            self.type = type
            self.errorType = errorType
        }
    }
}

extension OpenRouter.MessagesErrorEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
