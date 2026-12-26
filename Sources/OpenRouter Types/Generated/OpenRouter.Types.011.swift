public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatStreamChunk: Hashable, Sendable, JSON.Coded {
        public var choices: [OpenRouter.ChatStreamChoice]
        public var created: Int64
        public var id: String
        public var model: String
        public let object: OpenRouter.ChatStreamChunk.Object
        public var alignment: OpenRouter.ChatStreamChunk.Alignment?
        public var error: OpenRouter.ChatStreamChunk.Error?
        public var openrouterMetadata: OpenRouter.OpenRouterMetadata?
        public var safeguardResults: [OpenRouter.ChatStreamChunk.SafeguardResults]?
        public var serviceTier: String?
        public var systemFingerprint: String?
        public var usage: OpenRouter.ChatUsage?

        public init(
            choices: [OpenRouter.ChatStreamChoice],
            created: Int64,
            id: String,
            model: String,
            alignment: OpenRouter.ChatStreamChunk.Alignment? = nil,
            error: OpenRouter.ChatStreamChunk.Error? = nil,
            openrouterMetadata: OpenRouter.OpenRouterMetadata? = nil,
            safeguardResults: [OpenRouter.ChatStreamChunk.SafeguardResults]? = nil,
            serviceTier: String? = nil,
            systemFingerprint: String? = nil,
            usage: OpenRouter.ChatUsage? = nil
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.alignment = alignment
            self.error = error
            self.openrouterMetadata = openrouterMetadata
            self.safeguardResults = safeguardResults
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.object = .chatCompletionChunk
        }

        private init(
            choices: [OpenRouter.ChatStreamChoice],
            created: Int64,
            id: String,
            model: String,
            object: OpenRouter.ChatStreamChunk.Object,
            alignment: OpenRouter.ChatStreamChunk.Alignment?,
            error: OpenRouter.ChatStreamChunk.Error?,
            openrouterMetadata: OpenRouter.OpenRouterMetadata?,
            safeguardResults: [OpenRouter.ChatStreamChunk.SafeguardResults]?,
            serviceTier: String?,
            systemFingerprint: String?,
            usage: OpenRouter.ChatUsage?
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.object = object
            self.alignment = alignment
            self.error = error
            self.openrouterMetadata = openrouterMetadata
            self.safeguardResults = safeguardResults
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
        }
    }
}

extension OpenRouter.ChatStreamChunk.Error.Metadata.ErrorType {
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

extension OpenRouter.ChatStreamChunk.Error.Metadata {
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

extension OpenRouter.ChatStreamChunk.Error {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var errorType: OpenRouter.ChatStreamChunk.Error.Metadata.ErrorType
        public var providerCode: String?

        public init(errorType: OpenRouter.ChatStreamChunk.Error.Metadata.ErrorType, providerCode: String? = nil) {
            self.errorType = errorType
            self.providerCode = providerCode
        }
    }
}

extension OpenRouter.ChatStreamChunk.Object {
    public var description: String { rawValue }
}

extension OpenRouter.ChatStreamChunk.SafeguardResults {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("dangerous_tool_use") { return .armorSafeguardResult(try OpenRouter.ArmorSafeguardResult.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type", "status"]) { return .anthropicSafeguardResult(try OpenRouter.AnthropicSafeguardResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicSafeguardResult(let value): try OpenRouter.AnthropicSafeguardResult.coder.json(value)
                case .armorSafeguardResult(let value): try OpenRouter.ArmorSafeguardResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ChatStreamChunk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alignment: Hashable, Sendable, JSON.Coded {
        public var calls: [OpenRouter.AlignmentCallRecord]

        public init(calls: [OpenRouter.AlignmentCallRecord]) {
            self.calls = calls
        }
    }
}

extension OpenRouter.ChatStreamChunk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Int32
        public var message: String
        public var metadata: OpenRouter.ChatStreamChunk.Error.Metadata?

        public init(code: Int32, message: String, metadata: OpenRouter.ChatStreamChunk.Error.Metadata? = nil) {
            self.code = code
            self.message = message
            self.metadata = metadata
        }
    }
}

extension OpenRouter.ChatStreamChunk {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletionChunk = "chat.completion.chunk"
    }
}

extension OpenRouter.ChatStreamChunk {
    public enum SafeguardResults: Hashable, Sendable, JSON.Coded {
        indirect case anthropicSafeguardResult(OpenRouter.AnthropicSafeguardResult)
        indirect case armorSafeguardResult(OpenRouter.ArmorSafeguardResult)
        case other(JSON)
    }
}
