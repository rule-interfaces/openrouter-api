import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchResult: Hashable, Sendable, JSON.Coded {
        public var customId: String
        public var id: String
        public var error: OpenRouter.BatchResult.Error?
        public var response: OpenRouter.BatchResult.Response?

        public init(customId: String, id: String, error: OpenRouter.BatchResult.Error? = nil, response: OpenRouter.BatchResult.Response? = nil) {
            self.customId = customId
            self.id = id
            self.error = error
            self.response = response
        }
    }
}

extension OpenRouter.BatchResult.Error.ErrorType {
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

extension OpenRouter.BatchResult.Error {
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

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.FinishReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop": .stop
            case "length": .length
            case "tool_calls": .toolCalls
            case "content_filter": .contentFilter
            case "function_call": .functionCall
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stop: "stop"
        case .length: "length"
        case .toolCalls: "tool_calls"
        case .contentFilter: "content_filter"
        case .functionCall: "function_call"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogprobs: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var bytes: [Int64]?

        public init(logprob: Double, token: String, bytes: [Int64]? = nil) {
            self.logprob = logprob
            self.token = token
            self.bytes = bytes
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Refusal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogprobs: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var bytes: [Int64]?

        public init(logprob: Double, token: String, bytes: [Int64]? = nil) {
            self.logprob = logprob
            self.token = token
            self.bytes = bytes
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var topLogprobs: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Content.TopLogprobs]
        public var bytes: [Int64]?

        public init(logprob: Double, token: String, topLogprobs: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Content.TopLogprobs], bytes: [Int64]? = nil) {
            self.logprob = logprob
            self.token = token
            self.topLogprobs = topLogprobs
            self.bytes = bytes
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refusal: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var topLogprobs: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Refusal.TopLogprobs]
        public var bytes: [Int64]?

        public init(logprob: Double, token: String, topLogprobs: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Refusal.TopLogprobs], bytes: [Int64]? = nil) {
            self.logprob = logprob
            self.token = token
            self.topLogprobs = topLogprobs
            self.bytes = bytes
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ReasoningDetails {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("reasoning.server_tool_call") {
                    return .reasoningDetailServerToolCall(try OpenRouter.ReasoningDetailServerToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning.summary") { return .reasoningDetailSummary(try OpenRouter.ReasoningDetailSummary.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning.encrypted") { return .reasoningDetailEncrypted(try OpenRouter.ReasoningDetailEncrypted.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning.text") { return .reasoningDetailText(try OpenRouter.ReasoningDetailText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reasoningDetailSummary(let value): try OpenRouter.ReasoningDetailSummary.coder.json(value)
                case .reasoningDetailEncrypted(let value): try OpenRouter.ReasoningDetailEncrypted.coder.json(value)
                case .reasoningDetailText(let value): try OpenRouter.ReasoningDetailText.coder.json(value)
                case .reasoningDetailServerToolCall(let value): try OpenRouter.ReasoningDetailServerToolCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Role {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var name: String

        public init(arguments: String, name: String) {
            self.arguments = arguments
            self.name = name
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images.ImageUrl
        public let type: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images.TypeValue

        public init(imageUrl: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(
            imageUrl: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images.ImageUrl,
            type: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images.TypeValue
        ) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message {
    public enum ReasoningDetails: Hashable, Sendable, JSON.Coded {
        indirect case reasoningDetailSummary(OpenRouter.ReasoningDetailSummary)
        indirect case reasoningDetailEncrypted(OpenRouter.ReasoningDetailEncrypted)
        indirect case reasoningDetailText(OpenRouter.ReasoningDetailText)
        indirect case reasoningDetailServerToolCall(OpenRouter.ReasoningDetailServerToolCall)
        case other(JSON)
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolCalls: Hashable, Sendable, JSON.Coded {
        public var function: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls.Function
        public var id: String
        public var index: Int64
        public let type: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls.TypeValue

        public init(function: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls.Function, id: String, index: Int64) {
            self.function = function
            self.id = id
            self.index = index
            self.type = .function
        }

        private init(
            function: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls.Function,
            id: String,
            index: Int64,
            type: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls.TypeValue
        ) {
            self.function = function
            self.id = id
            self.index = index
            self.type = type
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case length
        case toolCalls
        case contentFilter
        case functionCall
        case error
        case other(String)
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logprobs: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Content]?
        public var refusal: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Refusal]?

        public init(
            content: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Content]? = nil,
            refusal: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs.Refusal]? = nil
        ) {
            self.content = content
            self.refusal = refusal
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public let role: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Role
        public var annotations: [OpenRouter.ChatAnnotation]?
        public var content: String?
        public var images: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images]?
        public var reasoning: String?
        public var reasoningDetails: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ReasoningDetails?]?
        public var refusal: String?
        public var toolCalls: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls]?

        public init(
            annotations: [OpenRouter.ChatAnnotation]? = nil,
            content: String? = nil,
            images: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images]? = nil,
            reasoning: String? = nil,
            reasoningDetails: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ReasoningDetails?]? = nil,
            refusal: String? = nil,
            toolCalls: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls]? = nil
        ) {
            self.annotations = annotations
            self.content = content
            self.images = images
            self.reasoning = reasoning
            self.reasoningDetails = reasoningDetails
            self.refusal = refusal
            self.toolCalls = toolCalls
            self.role = .assistant
        }

        private init(
            role: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Role,
            annotations: [OpenRouter.ChatAnnotation]?,
            content: String?,
            images: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.Images]?,
            reasoning: String?,
            reasoningDetails: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ReasoningDetails?]?,
            refusal: String?,
            toolCalls: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message.ToolCalls]?
        ) {
            self.role = role
            self.annotations = annotations
            self.content = content
            self.images = images
            self.reasoning = reasoning
            self.reasoningDetails = reasoningDetails
            self.refusal = refusal
            self.toolCalls = toolCalls
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug.Timings.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adapter_request": .adapterRequest
            case "upstream_headers_received": .upstreamHeadersReceived
            case "first_token_received": .firstTokenReceived
            case "upstream_body_ended": .upstreamBodyEnded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adapterRequest: "adapter_request"
        case .upstreamHeadersReceived: "upstream_headers_received"
        case .firstTokenReceived: "first_token_received"
        case .upstreamBodyEnded: "upstream_body_ended"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug.Timings {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adapterRequest
        case upstreamHeadersReceived
        case firstTokenReceived
        case upstreamBodyEnded
        case other(String)
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timings: Hashable, Sendable, JSON.Coded {
        public var epochMs: Int64
        public var event: OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug.Timings.Event
        public var startMs: Int64

        public init(epochMs: Int64, event: OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug.Timings.Event, startMs: Int64) {
            self.epochMs = epochMs
            self.event = event
            self.startMs = startMs
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Object {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.SafeguardResults {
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

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.PromptTokensDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheWriteTokensDetails: Hashable, Sendable, JSON.Coded {
        @Named("ttl_12h_tokens")
        public var ttl12HTokens: Int64?
        @Named("ttl_30m_tokens")
        public var ttl30MTokens: Int64?

        public init(ttl12HTokens: Int64? = nil, ttl30MTokens: Int64? = nil) {
            self.ttl12HTokens = ttl12HTokens
            self.ttl30MTokens = ttl30MTokens
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var imageTokens: Int64?
        public var reasoningTokens: Int64?

        public init(audioTokens: Int64? = nil, imageTokens: Int64? = nil, reasoningTokens: Int64? = nil) {
            self.audioTokens = audioTokens
            self.imageTokens = imageTokens
            self.reasoningTokens = reasoningTokens
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var cacheWriteTokens: Int64?
        public var cacheWriteTokensDetails: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.PromptTokensDetails.CacheWriteTokensDetails?
        public var cachedTokens: Int64?
        public var fileTokens: Int64?
        public var videoTokens: Int64?

        public init(
            audioTokens: Int64? = nil,
            cacheWriteTokens: Int64? = nil,
            cacheWriteTokensDetails: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.PromptTokensDetails.CacheWriteTokensDetails? = nil,
            cachedTokens: Int64? = nil,
            fileTokens: Int64? = nil,
            videoTokens: Int64? = nil
        ) {
            self.audioTokens = audioTokens
            self.cacheWriteTokens = cacheWriteTokens
            self.cacheWriteTokensDetails = cacheWriteTokensDetails
            self.cachedTokens = cachedTokens
            self.fileTokens = fileTokens
            self.videoTokens = videoTokens
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolUse: Hashable, Sendable, JSON.Coded {
        public var toolCallsExecuted: Int64?
        public var toolCallsRequested: Int64?
        public var webFetchRequests: Int64?
        public var webSearchRequests: Int64?

        public init(toolCallsExecuted: Int64? = nil, toolCallsRequested: Int64? = nil, webFetchRequests: Int64? = nil, webSearchRequests: Int64? = nil) {
            self.toolCallsExecuted = toolCallsExecuted
            self.toolCallsRequested = toolCallsRequested
            self.webFetchRequests = webFetchRequests
            self.webSearchRequests = webSearchRequests
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolUseDetails: Hashable, Sendable, JSON.Coded {
        public var toolCallsExecuted: Int64?
        public var toolCallsRequested: Int64?
        public var webFetchRequests: Int64?
        public var webSearchRequests: Int64?

        public init(toolCallsExecuted: Int64? = nil, toolCallsRequested: Int64? = nil, webFetchRequests: Int64? = nil, webSearchRequests: Int64? = nil) {
            self.toolCallsExecuted = toolCallsExecuted
            self.toolCallsRequested = toolCallsRequested
            self.webFetchRequests = webFetchRequests
            self.webSearchRequests = webSearchRequests
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var finishReason: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.FinishReason
        public var index: Int64
        public var message: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message
        public var logprobs: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs?
        public var nativeFinishReason: String?

        public init(
            finishReason: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.FinishReason,
            index: Int64,
            message: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Message,
            logprobs: OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices.Logprobs? = nil,
            nativeFinishReason: String? = nil
        ) {
            self.finishReason = finishReason
            self.index = index
            self.message = message
            self.logprobs = logprobs
            self.nativeFinishReason = nativeFinishReason
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Debug: Hashable, Sendable, JSON.Coded {
        public var echoUpstreamBody: JSON?
        public var timings: OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug.Timings?
        @Rest
        public var additional: [String: JSON]

        public init(echoUpstreamBody: JSON? = nil, timings: OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug.Timings? = nil, additional: [String: JSON] = [:]) {
            self.echoUpstreamBody = echoUpstreamBody
            self.timings = timings
            self.additional = additional
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletion = "chat.completion"
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion {
    public enum SafeguardResults: Hashable, Sendable, JSON.Coded {
        indirect case anthropicSafeguardResult(OpenRouter.AnthropicSafeguardResult)
        indirect case armorSafeguardResult(OpenRouter.ArmorSafeguardResult)
        case other(JSON)
    }
}

extension OpenRouter.BatchResult.Response.Body.ChatCompletion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var completionTokensDetails: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.CompletionTokensDetails?
        public var promptTokensDetails: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.PromptTokensDetails?
        public var serverToolUse: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.ServerToolUse?
        public var serverToolUseDetails: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.ServerToolUseDetails?

        public init(
            completionTokens: Int64,
            promptTokens: Int64,
            totalTokens: Int64,
            completionTokensDetails: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.CompletionTokensDetails? = nil,
            promptTokensDetails: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.PromptTokensDetails? = nil,
            serverToolUse: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.ServerToolUse? = nil,
            serverToolUseDetails: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage.ServerToolUseDetails? = nil
        ) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.completionTokensDetails = completionTokensDetails
            self.promptTokensDetails = promptTokensDetails
            self.serverToolUse = serverToolUse
            self.serverToolUseDetails = serverToolUseDetails
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.Container.ContextManagement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedEdits: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.Container.Role {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.Container.StopReason {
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

extension OpenRouter.BatchResult.Response.Body.Container.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.Container.Usage.Speed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fast": .fast
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fast: "fast"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.Container.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeferredToolsDetails: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var turns: Int64

        public init(completionTokens: Int64, promptTokens: Int64, totalTokens: Int64, turns: Int64) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.turns = turns
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.Container.Usage {
    public enum Speed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fast
        case standard
        case other(String)
    }
}

extension OpenRouter.BatchResult.Response.Body.Container {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextManagement: Hashable, Sendable, JSON.Coded {
        public var appliedEdits: [OpenRouter.BatchResult.Response.Body.Container.ContextManagement.AppliedEdits]

        public init(appliedEdits: [OpenRouter.BatchResult.Response.Body.Container.ContextManagement.AppliedEdits]) {
            self.appliedEdits = appliedEdits
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.Container {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenRouter.BatchResult.Response.Body.Container {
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

extension OpenRouter.BatchResult.Response.Body.Container {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenRouter.BatchResult.Response.Body.Container {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var cacheCreation: OpenRouter.AnthropicCacheCreation?
        public var cacheCreationInputTokens: Int64?
        public var cacheReadInputTokens: Int64?
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var deferredToolsDetails: OpenRouter.BatchResult.Response.Body.Container.Usage.DeferredToolsDetails?
        public var inferenceGeo: String?
        public var isByok: Bool?
        public var iterations: [OpenRouter.AnthropicUsageIteration]?
        public var outputTokensDetails: OpenRouter.AnthropicOutputTokensDetails?
        public var serverToolUse: OpenRouter.ORAnthropicServerToolUsage?
        public var serviceTier: String?
        public var speed: OpenRouter.BatchResult.Response.Body.Container.Usage.Speed?

        public init(
            inputTokens: Int64,
            outputTokens: Int64,
            cacheCreation: OpenRouter.AnthropicCacheCreation? = nil,
            cacheCreationInputTokens: Int64? = nil,
            cacheReadInputTokens: Int64? = nil,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            deferredToolsDetails: OpenRouter.BatchResult.Response.Body.Container.Usage.DeferredToolsDetails? = nil,
            inferenceGeo: String? = nil,
            isByok: Bool? = nil,
            iterations: [OpenRouter.AnthropicUsageIteration]? = nil,
            outputTokensDetails: OpenRouter.AnthropicOutputTokensDetails? = nil,
            serverToolUse: OpenRouter.ORAnthropicServerToolUsage? = nil,
            serviceTier: String? = nil,
            speed: OpenRouter.BatchResult.Response.Body.Container.Usage.Speed? = nil
        ) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.cost = cost
            self.costDetails = costDetails
            self.deferredToolsDetails = deferredToolsDetails
            self.inferenceGeo = inferenceGeo
            self.isByok = isByok
            self.iterations = iterations
            self.outputTokensDetails = outputTokensDetails
            self.serverToolUse = serverToolUse
            self.serviceTier = serviceTier
            self.speed = speed
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.List.Data.Embedding {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BatchResult.Response.Body.List.Data.Object {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.List.Data {
    public enum Embedding: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.BatchResult.Response.Body.List.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embedding
    }
}

extension OpenRouter.BatchResult.Response.Body.List.Object {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.List.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var fileTokens: Int64?
        public var imageTokens: Int64?
        public var textTokens: Int64?
        public var videoTokens: Int64?

        public init(audioTokens: Int64? = nil, fileTokens: Int64? = nil, imageTokens: Int64? = nil, textTokens: Int64? = nil, videoTokens: Int64? = nil) {
            self.audioTokens = audioTokens
            self.fileTokens = fileTokens
            self.imageTokens = imageTokens
            self.textTokens = textTokens
            self.videoTokens = videoTokens
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var embedding: OpenRouter.BatchResult.Response.Body.List.Data.Embedding
        public let object: OpenRouter.BatchResult.Response.Body.List.Data.Object
        public var documentIndex: Int64?
        public var index: Int64?

        public init(embedding: OpenRouter.BatchResult.Response.Body.List.Data.Embedding, documentIndex: Int64? = nil, index: Int64? = nil) {
            self.embedding = embedding
            self.documentIndex = documentIndex
            self.index = index
            self.object = .embedding
        }

        private init(embedding: OpenRouter.BatchResult.Response.Body.List.Data.Embedding, object: OpenRouter.BatchResult.Response.Body.List.Data.Object, documentIndex: Int64?, index: Int64?) {
            self.embedding = embedding
            self.object = object
            self.documentIndex = documentIndex
            self.index = index
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension OpenRouter.BatchResult.Response.Body.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var isByok: Bool?
        public var promptTokensDetails: OpenRouter.BatchResult.Response.Body.List.Usage.PromptTokensDetails?

        public init(
            promptTokens: Int64,
            totalTokens: Int64,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            isByok: Bool? = nil,
            promptTokensDetails: OpenRouter.BatchResult.Response.Body.List.Usage.PromptTokensDetails? = nil
        ) {
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.cost = cost
            self.costDetails = costDetails
            self.isByok = isByok
            self.promptTokensDetails = promptTokensDetails
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.Data.Format {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.Data {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pcm
    }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.ByteLength.Format {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.ByteLength {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pcm
    }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["format"] == .string("pcm") {
                    do throws(JSON.Error) {
                        return .byteLength(try OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.ByteLength.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["format"] == .string("pcm") { return .data(try OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.Data.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .data(let value): try OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.Data.coder.json(value)
                case .byteLength(let value): try OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.ByteLength.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var bitsPerSample: Double
        public var channels: Int64
        public var data: String
        public let format: OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.Data.Format
        public var sampleRate: Int64

        public init(bitsPerSample: Double, channels: Int64, data: String, sampleRate: Int64) {
            self.bitsPerSample = bitsPerSample
            self.channels = channels
            self.data = data
            self.sampleRate = sampleRate
            self.format = .pcm
        }

        private init(bitsPerSample: Double, channels: Int64, data: String, format: OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.Data.Format, sampleRate: Int64) {
            self.bitsPerSample = bitsPerSample
            self.channels = channels
            self.data = data
            self.format = format
            self.sampleRate = sampleRate
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ByteLength: Hashable, Sendable, JSON.Coded {
        public var bitsPerSample: Double
        public var byteLength: Int64
        public var channels: Int64
        public let format: OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.ByteLength.Format
        public var sampleRate: Int64
        public var sha256: String

        public init(bitsPerSample: Double, byteLength: Int64, channels: Int64, sampleRate: Int64, sha256: String) {
            self.bitsPerSample = bitsPerSample
            self.byteLength = byteLength
            self.channels = channels
            self.sampleRate = sampleRate
            self.sha256 = sha256
            self.format = .pcm
        }

        private init(bitsPerSample: Double, byteLength: Int64, channels: Int64, format: OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.ByteLength.Format, sampleRate: Int64, sha256: String) {
            self.bitsPerSample = bitsPerSample
            self.byteLength = byteLength
            self.channels = channels
            self.format = format
            self.sampleRate = sampleRate
            self.sha256 = sha256
        }
    }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech.Object {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech {
    public enum Audio: Hashable, Sendable, JSON.Coded {
        indirect case data(OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.Data)
        indirect case byteLength(OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio.ByteLength)
        case other(JSON)
    }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioSpeech = "audio.speech"
    }
}

extension OpenRouter.BatchResult.Response.Body.AudioSpeech {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64

        public init(completionTokens: Int64, promptTokens: Int64, totalTokens: Int64) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
        }
    }
}

extension OpenRouter.BatchResult.Response.Body {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("assistant") && json["type"] == .string("message") {
                    return .container(try OpenRouter.BatchResult.Response.Body.Container.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("response") { return .response(try OpenRouter.OpenResponsesResult.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("chat.completion") { return .chatCompletion(try OpenRouter.BatchResult.Response.Body.ChatCompletion.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("audio.speech") { return .audioSpeech(try OpenRouter.BatchResult.Response.Body.AudioSpeech.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("list") { return .list(try OpenRouter.BatchResult.Response.Body.List.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["created", "expires_at", "data"]) {
                    return .batchImageGenerationResponse(try OpenRouter.BatchImageGenerationResponse.coder.parse(json: json))
                }
                if json.isObject && OpenRouter.has(json, ["text"]) { return .sttResponse(try OpenRouter.STTResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatCompletion(let value): try OpenRouter.BatchResult.Response.Body.ChatCompletion.coder.json(value)
                case .response(let value): try OpenRouter.OpenResponsesResult.coder.json(value)
                case .container(let value): try OpenRouter.BatchResult.Response.Body.Container.coder.json(value)
                case .list(let value): try OpenRouter.BatchResult.Response.Body.List.coder.json(value)
                case .audioSpeech(let value): try OpenRouter.BatchResult.Response.Body.AudioSpeech.coder.json(value)
                case .sttResponse(let value): try OpenRouter.STTResponse.coder.json(value)
                case .batchImageGenerationResponse(let value): try OpenRouter.BatchImageGenerationResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BatchResult.Response.Body {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletion: Hashable, Sendable, JSON.Coded {
        public var choices: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices]
        public var created: Int64
        public var id: String
        public var model: String
        public let object: OpenRouter.BatchResult.Response.Body.ChatCompletion.Object
        public var alignment: OpenRouter.Alignment?
        public var debug: OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug?
        public var openrouterMetadata: OpenRouter.OpenRouterMetadata?
        public var provider: String?
        public var safeguardResults: [OpenRouter.BatchResult.Response.Body.ChatCompletion.SafeguardResults]?
        public var serviceTier: String?
        public var systemFingerprint: String?
        public var usage: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage?

        public init(
            choices: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices],
            created: Int64,
            id: String,
            model: String,
            alignment: OpenRouter.Alignment? = nil,
            debug: OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug? = nil,
            openrouterMetadata: OpenRouter.OpenRouterMetadata? = nil,
            provider: String? = nil,
            safeguardResults: [OpenRouter.BatchResult.Response.Body.ChatCompletion.SafeguardResults]? = nil,
            serviceTier: String? = nil,
            systemFingerprint: String? = nil,
            usage: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage? = nil
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.alignment = alignment
            self.debug = debug
            self.openrouterMetadata = openrouterMetadata
            self.provider = provider
            self.safeguardResults = safeguardResults
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.object = .chatCompletion
        }

        private init(
            choices: [OpenRouter.BatchResult.Response.Body.ChatCompletion.Choices],
            created: Int64,
            id: String,
            model: String,
            object: OpenRouter.BatchResult.Response.Body.ChatCompletion.Object,
            alignment: OpenRouter.Alignment?,
            debug: OpenRouter.BatchResult.Response.Body.ChatCompletion.Debug?,
            openrouterMetadata: OpenRouter.OpenRouterMetadata?,
            provider: String?,
            safeguardResults: [OpenRouter.BatchResult.Response.Body.ChatCompletion.SafeguardResults]?,
            serviceTier: String?,
            systemFingerprint: String?,
            usage: OpenRouter.BatchResult.Response.Body.ChatCompletion.Usage?
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.object = object
            self.alignment = alignment
            self.debug = debug
            self.openrouterMetadata = openrouterMetadata
            self.provider = provider
            self.safeguardResults = safeguardResults
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
        }
    }
}

extension OpenRouter.BatchResult.Response.Body {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Container: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.ORAnthropicContentBlock]
        public var id: String
        public var model: String
        public let role: OpenRouter.BatchResult.Response.Body.Container.Role
        public let type: OpenRouter.BatchResult.Response.Body.Container.TypeValue
        public var usage: OpenRouter.BatchResult.Response.Body.Container.Usage
        public var container: OpenRouter.AnthropicContainer?
        public var contextManagement: OpenRouter.BatchResult.Response.Body.Container.ContextManagement?
        public var inputTransformations: [OpenRouter.AnthropicInputTransformation]?
        public var openrouterMetadata: OpenRouter.OpenRouterMetadata?
        public var provider: String?
        public var safeguardResults: [OpenRouter.AnthropicSafeguardResult]?
        public var stopDetails: OpenRouter.AnthropicRefusalStopDetails?
        public var stopReason: OpenRouter.BatchResult.Response.Body.Container.StopReason?
        public var stopSequence: String?

        public init(
            content: [OpenRouter.ORAnthropicContentBlock],
            id: String,
            model: String,
            usage: OpenRouter.BatchResult.Response.Body.Container.Usage,
            container: OpenRouter.AnthropicContainer? = nil,
            contextManagement: OpenRouter.BatchResult.Response.Body.Container.ContextManagement? = nil,
            inputTransformations: [OpenRouter.AnthropicInputTransformation]? = nil,
            openrouterMetadata: OpenRouter.OpenRouterMetadata? = nil,
            provider: String? = nil,
            safeguardResults: [OpenRouter.AnthropicSafeguardResult]? = nil,
            stopDetails: OpenRouter.AnthropicRefusalStopDetails? = nil,
            stopReason: OpenRouter.BatchResult.Response.Body.Container.StopReason? = nil,
            stopSequence: String? = nil
        ) {
            self.content = content
            self.id = id
            self.model = model
            self.usage = usage
            self.container = container
            self.contextManagement = contextManagement
            self.inputTransformations = inputTransformations
            self.openrouterMetadata = openrouterMetadata
            self.provider = provider
            self.safeguardResults = safeguardResults
            self.stopDetails = stopDetails
            self.stopReason = stopReason
            self.stopSequence = stopSequence
            self.role = .assistant
            self.type = .message
        }

        private init(
            content: [OpenRouter.ORAnthropicContentBlock],
            id: String,
            model: String,
            role: OpenRouter.BatchResult.Response.Body.Container.Role,
            type: OpenRouter.BatchResult.Response.Body.Container.TypeValue,
            usage: OpenRouter.BatchResult.Response.Body.Container.Usage,
            container: OpenRouter.AnthropicContainer?,
            contextManagement: OpenRouter.BatchResult.Response.Body.Container.ContextManagement?,
            inputTransformations: [OpenRouter.AnthropicInputTransformation]?,
            openrouterMetadata: OpenRouter.OpenRouterMetadata?,
            provider: String?,
            safeguardResults: [OpenRouter.AnthropicSafeguardResult]?,
            stopDetails: OpenRouter.AnthropicRefusalStopDetails?,
            stopReason: OpenRouter.BatchResult.Response.Body.Container.StopReason?,
            stopSequence: String?
        ) {
            self.content = content
            self.id = id
            self.model = model
            self.role = role
            self.type = type
            self.usage = usage
            self.container = container
            self.contextManagement = contextManagement
            self.inputTransformations = inputTransformations
            self.openrouterMetadata = openrouterMetadata
            self.provider = provider
            self.safeguardResults = safeguardResults
            self.stopDetails = stopDetails
            self.stopReason = stopReason
            self.stopSequence = stopSequence
        }
    }
}

extension OpenRouter.BatchResult.Response.Body {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.BatchResult.Response.Body.List.Data]
        public var model: String
        public let object: OpenRouter.BatchResult.Response.Body.List.Object
        public var id: String?
        public var usage: OpenRouter.BatchResult.Response.Body.List.Usage?

        public init(data: [OpenRouter.BatchResult.Response.Body.List.Data], model: String, id: String? = nil, usage: OpenRouter.BatchResult.Response.Body.List.Usage? = nil) {
            self.data = data
            self.model = model
            self.id = id
            self.usage = usage
            self.object = .list
        }

        private init(
            data: [OpenRouter.BatchResult.Response.Body.List.Data],
            model: String,
            object: OpenRouter.BatchResult.Response.Body.List.Object,
            id: String?,
            usage: OpenRouter.BatchResult.Response.Body.List.Usage?
        ) {
            self.data = data
            self.model = model
            self.object = object
            self.id = id
            self.usage = usage
        }
    }
}

extension OpenRouter.BatchResult.Response.Body {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioSpeech: Hashable, Sendable, JSON.Coded {
        public var audio: OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio
        public var model: String
        public let object: OpenRouter.BatchResult.Response.Body.AudioSpeech.Object
        public var usage: OpenRouter.BatchResult.Response.Body.AudioSpeech.Usage

        public init(audio: OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio, model: String, usage: OpenRouter.BatchResult.Response.Body.AudioSpeech.Usage) {
            self.audio = audio
            self.model = model
            self.usage = usage
            self.object = .audioSpeech
        }

        private init(
            audio: OpenRouter.BatchResult.Response.Body.AudioSpeech.Audio,
            model: String,
            object: OpenRouter.BatchResult.Response.Body.AudioSpeech.Object,
            usage: OpenRouter.BatchResult.Response.Body.AudioSpeech.Usage
        ) {
            self.audio = audio
            self.model = model
            self.object = object
            self.usage = usage
        }
    }
}

extension OpenRouter.BatchResult.Response {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletion(OpenRouter.BatchResult.Response.Body.ChatCompletion)
        indirect case response(OpenRouter.OpenResponsesResult)
        indirect case container(OpenRouter.BatchResult.Response.Body.Container)
        indirect case list(OpenRouter.BatchResult.Response.Body.List)
        indirect case audioSpeech(OpenRouter.BatchResult.Response.Body.AudioSpeech)
        indirect case sttResponse(OpenRouter.STTResponse)
        indirect case batchImageGenerationResponse(OpenRouter.BatchImageGenerationResponse)
        case other(JSON)
    }
}

extension OpenRouter.BatchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var type: String
        public var errorType: OpenRouter.BatchResult.Error.ErrorType?
        public var param: String?

        public init(message: String, type: String, errorType: OpenRouter.BatchResult.Error.ErrorType? = nil, param: String? = nil) {
            self.message = message
            self.type = type
            self.errorType = errorType
            self.param = param
        }
    }
}

extension OpenRouter.BatchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var body: OpenRouter.BatchResult.Response.Body
        public var statusCode: Int64
        public var requestId: String?

        public init(body: OpenRouter.BatchResult.Response.Body, statusCode: Int64, requestId: String? = nil) {
            self.body = body
            self.statusCode = statusCode
            self.requestId = requestId
        }
    }
}
