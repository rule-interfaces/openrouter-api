public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenResponsesResult: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var id: String
        public var model: String
        public let object: OpenRouter.OpenResponsesResult.Object
        public var output: [OpenRouter.OutputItems]
        public var parallelToolCalls: Bool
        public var status: OpenRouter.OpenResponsesResult.Status
        public var toolChoice: OpenRouter.OpenAIResponsesToolChoice
        public var tools: [OpenRouter.OpenResponsesResult.Tools]
        public var background: Bool?
        public var completedAt: Int64?
        public var error: OpenRouter.OpenResponsesErrorField?
        public var frequencyPenalty: Double?
        public var incompleteDetails: OpenRouter.IncompleteDetails?
        public var instructions: OpenRouter.BaseInputs?
        public var maxOutputTokens: Int64?
        public var maxToolCalls: Int64?
        public var metadata: [String: String]?
        public var outputText: String?
        public var presencePenalty: Double?
        public var previousResponseId: String?
        public var prompt: OpenRouter.StoredPromptTemplate?
        public var promptCacheKey: String?
        public var promptCacheOptions: OpenRouter.PromptCacheOptionsEcho?
        public var reasoning: OpenRouter.BaseReasoningConfig?
        public var safetyIdentifier: String?
        public var serviceTier: String?
        public var store: Bool?
        public var temperature: Double?
        public var text: OpenRouter.TextExtendedConfig?
        public var topLogprobs: Int64?
        public var topP: Double?
        public var truncation: OpenRouter.OpenResponsesResult.Truncation?
        public var usage: OpenRouter.OpenResponsesResult.Usage?
        public var user: String?
        public var accessPrograms: OpenRouter.OpenResponsesResult.AccessPrograms?
        public var alignment: OpenRouter.Alignment?
        public var errorType: OpenRouter.OpenResponsesResult.ErrorType?
        public var inputTransformations: [OpenRouter.ResponsesInputTransformation]?
        public var openrouterMetadata: OpenRouter.OpenRouterMetadata?
        public var safeguardResults: [OpenRouter.OpenResponsesResult.SafeguardResults]?
        public var warnings: [String]?

        @inline(never)
        public init(
            createdAt: Int64,
            id: String,
            model: String,
            output: [OpenRouter.OutputItems],
            parallelToolCalls: Bool,
            status: OpenRouter.OpenResponsesResult.Status,
            toolChoice: OpenRouter.OpenAIResponsesToolChoice,
            tools: [OpenRouter.OpenResponsesResult.Tools],
            background: Bool? = nil,
            completedAt: Int64? = nil,
            error: OpenRouter.OpenResponsesErrorField? = nil,
            frequencyPenalty: Double? = nil,
            incompleteDetails: OpenRouter.IncompleteDetails? = nil,
            instructions: OpenRouter.BaseInputs? = nil,
            maxOutputTokens: Int64? = nil,
            maxToolCalls: Int64? = nil,
            metadata: [String: String]? = nil,
            outputText: String? = nil,
            presencePenalty: Double? = nil,
            previousResponseId: String? = nil,
            prompt: OpenRouter.StoredPromptTemplate? = nil,
            promptCacheKey: String? = nil,
            promptCacheOptions: OpenRouter.PromptCacheOptionsEcho? = nil,
            reasoning: OpenRouter.BaseReasoningConfig? = nil,
            safetyIdentifier: String? = nil,
            serviceTier: String? = nil,
            store: Bool? = nil,
            temperature: Double? = nil,
            text: OpenRouter.TextExtendedConfig? = nil,
            topLogprobs: Int64? = nil,
            topP: Double? = nil,
            truncation: OpenRouter.OpenResponsesResult.Truncation? = nil,
            usage: OpenRouter.OpenResponsesResult.Usage? = nil,
            user: String? = nil,
            accessPrograms: OpenRouter.OpenResponsesResult.AccessPrograms? = nil,
            alignment: OpenRouter.Alignment? = nil,
            errorType: OpenRouter.OpenResponsesResult.ErrorType? = nil,
            inputTransformations: [OpenRouter.ResponsesInputTransformation]? = nil,
            openrouterMetadata: OpenRouter.OpenRouterMetadata? = nil,
            safeguardResults: [OpenRouter.OpenResponsesResult.SafeguardResults]? = nil,
            warnings: [String]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.model = model
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.status = status
            self.toolChoice = toolChoice
            self.tools = tools
            self.background = background
            self.completedAt = completedAt
            self.error = error
            self.frequencyPenalty = frequencyPenalty
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.maxOutputTokens = maxOutputTokens
            self.maxToolCalls = maxToolCalls
            self.metadata = metadata
            self.outputText = outputText
            self.presencePenalty = presencePenalty
            self.previousResponseId = previousResponseId
            self.prompt = prompt
            self.promptCacheKey = promptCacheKey
            self.promptCacheOptions = promptCacheOptions
            self.reasoning = reasoning
            self.safetyIdentifier = safetyIdentifier
            self.serviceTier = serviceTier
            self.store = store
            self.temperature = temperature
            self.text = text
            self.topLogprobs = topLogprobs
            self.topP = topP
            self.truncation = truncation
            self.usage = usage
            self.user = user
            self.accessPrograms = accessPrograms
            self.alignment = alignment
            self.errorType = errorType
            self.inputTransformations = inputTransformations
            self.openrouterMetadata = openrouterMetadata
            self.safeguardResults = safeguardResults
            self.warnings = warnings
            self.object = .response
        }

        private init(
            createdAt: Int64,
            id: String,
            model: String,
            object: OpenRouter.OpenResponsesResult.Object,
            output: [OpenRouter.OutputItems],
            parallelToolCalls: Bool,
            status: OpenRouter.OpenResponsesResult.Status,
            toolChoice: OpenRouter.OpenAIResponsesToolChoice,
            tools: [OpenRouter.OpenResponsesResult.Tools],
            background: Bool?,
            completedAt: Int64?,
            error: OpenRouter.OpenResponsesErrorField?,
            frequencyPenalty: Double?,
            incompleteDetails: OpenRouter.IncompleteDetails?,
            instructions: OpenRouter.BaseInputs?,
            maxOutputTokens: Int64?,
            maxToolCalls: Int64?,
            metadata: [String: String]?,
            outputText: String?,
            presencePenalty: Double?,
            previousResponseId: String?,
            prompt: OpenRouter.StoredPromptTemplate?,
            promptCacheKey: String?,
            promptCacheOptions: OpenRouter.PromptCacheOptionsEcho?,
            reasoning: OpenRouter.BaseReasoningConfig?,
            safetyIdentifier: String?,
            serviceTier: String?,
            store: Bool?,
            temperature: Double?,
            text: OpenRouter.TextExtendedConfig?,
            topLogprobs: Int64?,
            topP: Double?,
            truncation: OpenRouter.OpenResponsesResult.Truncation?,
            usage: OpenRouter.OpenResponsesResult.Usage?,
            user: String?,
            accessPrograms: OpenRouter.OpenResponsesResult.AccessPrograms?,
            alignment: OpenRouter.Alignment?,
            errorType: OpenRouter.OpenResponsesResult.ErrorType?,
            inputTransformations: [OpenRouter.ResponsesInputTransformation]?,
            openrouterMetadata: OpenRouter.OpenRouterMetadata?,
            safeguardResults: [OpenRouter.OpenResponsesResult.SafeguardResults]?,
            warnings: [String]?
        ) {
            self.createdAt = createdAt
            self.id = id
            self.model = model
            self.object = object
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.status = status
            self.toolChoice = toolChoice
            self.tools = tools
            self.background = background
            self.completedAt = completedAt
            self.error = error
            self.frequencyPenalty = frequencyPenalty
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.maxOutputTokens = maxOutputTokens
            self.maxToolCalls = maxToolCalls
            self.metadata = metadata
            self.outputText = outputText
            self.presencePenalty = presencePenalty
            self.previousResponseId = previousResponseId
            self.prompt = prompt
            self.promptCacheKey = promptCacheKey
            self.promptCacheOptions = promptCacheOptions
            self.reasoning = reasoning
            self.safetyIdentifier = safetyIdentifier
            self.serviceTier = serviceTier
            self.store = store
            self.temperature = temperature
            self.text = text
            self.topLogprobs = topLogprobs
            self.topP = topP
            self.truncation = truncation
            self.usage = usage
            self.user = user
            self.accessPrograms = accessPrograms
            self.alignment = alignment
            self.errorType = errorType
            self.inputTransformations = inputTransformations
            self.openrouterMetadata = openrouterMetadata
            self.safeguardResults = safeguardResults
            self.warnings = warnings
        }
    }
}

extension OpenRouter.OpenResponsesResult.Object {
    public var description: String { rawValue }
}

extension OpenRouter.OpenResponsesResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "incomplete": .incomplete
            case "in_progress": .inProgress
            case "failed": .failed
            case "cancelled": .cancelled
            case "queued": .queued
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .inProgress: "in_progress"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .queued: "queued"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenResponsesResult.Tools.Function.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenResponsesResult.Tools.Function.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenResponsesResult.Tools.Function {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenRouter.OpenResponsesResult.Tools.Function {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}

extension OpenRouter.OpenResponsesResult.Tools {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["execution"] == .string("client") && json["type"] == .string("video_read") { return .videoReadTool(try OpenRouter.VideoReadTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_use_preview") { return .computerUseServerTool(try OpenRouter.ComputerUseServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("namespace") { return .namespaceTool(try OpenRouter.NamespaceTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .function(try OpenRouter.OpenResponsesResult.Tools.Function.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .fileSearchServerTool(try OpenRouter.FileSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .codeInterpreterServerTool(try OpenRouter.CodeInterpreterServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .mcpServerTool(try OpenRouter.McpServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customTool(try OpenRouter.CustomTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_preview") { return .previewWebSearchServerTool(try OpenRouter.PreviewWebSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_preview_2025_03_11") {
                    return .preview20250311WebSearchServerTool(try OpenRouter.Preview20250311WebSearchServerTool.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search") { return .legacyWebSearchServerTool(try OpenRouter.LegacyWebSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_2025_08_26") { return .webSearchServerTool(try OpenRouter.WebSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation") { return .imageGenerationServerTool(try OpenRouter.ImageGenerationServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local_shell") { return .codexLocalShellTool(try OpenRouter.CodexLocalShellTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell") { return .shellServerTool(try OpenRouter.ShellServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch") { return .applyPatchServerTool(try OpenRouter.ApplyPatchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock") { return .clockTool(try OpenRouter.ClockTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .function(let value): try OpenRouter.OpenResponsesResult.Tools.Function.coder.json(value)
                case .previewWebSearchServerTool(let value): try OpenRouter.PreviewWebSearchServerTool.coder.json(value)
                case .preview20250311WebSearchServerTool(let value): try OpenRouter.Preview20250311WebSearchServerTool.coder.json(value)
                case .legacyWebSearchServerTool(let value): try OpenRouter.LegacyWebSearchServerTool.coder.json(value)
                case .webSearchServerTool(let value): try OpenRouter.WebSearchServerTool.coder.json(value)
                case .fileSearchServerTool(let value): try OpenRouter.FileSearchServerTool.coder.json(value)
                case .computerUseServerTool(let value): try OpenRouter.ComputerUseServerTool.coder.json(value)
                case .codeInterpreterServerTool(let value): try OpenRouter.CodeInterpreterServerTool.coder.json(value)
                case .mcpServerTool(let value): try OpenRouter.McpServerTool.coder.json(value)
                case .imageGenerationServerTool(let value): try OpenRouter.ImageGenerationServerTool.coder.json(value)
                case .codexLocalShellTool(let value): try OpenRouter.CodexLocalShellTool.coder.json(value)
                case .shellServerTool(let value): try OpenRouter.ShellServerTool.coder.json(value)
                case .applyPatchServerTool(let value): try OpenRouter.ApplyPatchServerTool.coder.json(value)
                case .customTool(let value): try OpenRouter.CustomTool.coder.json(value)
                case .namespaceTool(let value): try OpenRouter.NamespaceTool.coder.json(value)
                case .clockTool(let value): try OpenRouter.ClockTool.coder.json(value)
                case .videoReadTool(let value): try OpenRouter.VideoReadTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OpenResponsesResult.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.OpenResponsesResult.Tools.Function.TypeValue
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var allowedCallers: [OpenRouter.OpenResponsesResult.Tools.Function.AllowedCallers]?
        public var async: Bool?
        public var deferLoading: Bool?
        public var outputSchema: JSON?

        public init(
            name: String,
            description: String? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil,
            allowedCallers: [OpenRouter.OpenResponsesResult.Tools.Function.AllowedCallers]? = nil,
            async: Bool? = nil,
            deferLoading: Bool? = nil,
            outputSchema: JSON? = nil
        ) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.allowedCallers = allowedCallers
            self.async = async
            self.deferLoading = deferLoading
            self.outputSchema = outputSchema
            self.type = .function
        }

        private init(
            name: String,
            type: OpenRouter.OpenResponsesResult.Tools.Function.TypeValue,
            description: String?,
            parameters: JSON?,
            strict: Bool?,
            allowedCallers: [OpenRouter.OpenResponsesResult.Tools.Function.AllowedCallers]?,
            async: Bool?,
            deferLoading: Bool?,
            outputSchema: JSON?
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.allowedCallers = allowedCallers
            self.async = async
            self.deferLoading = deferLoading
            self.outputSchema = outputSchema
        }
    }
}

extension OpenRouter.OpenResponsesResult.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenResponsesResult.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64
        public var cacheWriteTokens: Int64?
        public var cacheWriteTokensDetails: OpenRouter.CacheWriteTokensDetails?

        public init(cachedTokens: Int64, cacheWriteTokens: Int64? = nil, cacheWriteTokensDetails: OpenRouter.CacheWriteTokensDetails? = nil) {
            self.cachedTokens = cachedTokens
            self.cacheWriteTokens = cacheWriteTokens
            self.cacheWriteTokensDetails = cacheWriteTokensDetails
        }
    }
}

extension OpenRouter.OpenResponsesResult.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var reasoningTokens: Int64

        public init(reasoningTokens: Int64) {
            self.reasoningTokens = reasoningTokens
        }
    }
}

extension OpenRouter.OpenResponsesResult.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostDetails: Hashable, Sendable, JSON.Coded {
        public var upstreamInferenceInputCost: Double
        public var upstreamInferenceOutputCost: Double
        public var serverToolCost: Double?
        public var upstreamInferenceCost: Double?
        public var upstreamInferenceRequestCost: Double?

        public init(
            upstreamInferenceInputCost: Double,
            upstreamInferenceOutputCost: Double,
            serverToolCost: Double? = nil,
            upstreamInferenceCost: Double? = nil,
            upstreamInferenceRequestCost: Double? = nil
        ) {
            self.upstreamInferenceInputCost = upstreamInferenceInputCost
            self.upstreamInferenceOutputCost = upstreamInferenceOutputCost
            self.serverToolCost = serverToolCost
            self.upstreamInferenceCost = upstreamInferenceCost
            self.upstreamInferenceRequestCost = upstreamInferenceRequestCost
        }
    }
}

extension OpenRouter.OpenResponsesResult.AccessPrograms.Cyber {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "daybreak_blue": .daybreakBlue
            case "daybreak_red": .daybreakRed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .daybreakBlue: "daybreak_blue"
        case .daybreakRed: "daybreak_red"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenResponsesResult.AccessPrograms {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case daybreakBlue
        case daybreakRed
        case other(String)
    }
}

extension OpenRouter.OpenResponsesResult.ErrorType {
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

extension OpenRouter.OpenResponsesResult.SafeguardResults {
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

extension OpenRouter.OpenResponsesResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}

extension OpenRouter.OpenResponsesResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case inProgress
        case failed
        case cancelled
        case queued
        case other(String)
    }
}

extension OpenRouter.OpenResponsesResult {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case function(OpenRouter.OpenResponsesResult.Tools.Function)
        indirect case previewWebSearchServerTool(OpenRouter.PreviewWebSearchServerTool)
        indirect case preview20250311WebSearchServerTool(OpenRouter.Preview20250311WebSearchServerTool)
        indirect case legacyWebSearchServerTool(OpenRouter.LegacyWebSearchServerTool)
        indirect case webSearchServerTool(OpenRouter.WebSearchServerTool)
        indirect case fileSearchServerTool(OpenRouter.FileSearchServerTool)
        indirect case computerUseServerTool(OpenRouter.ComputerUseServerTool)
        indirect case codeInterpreterServerTool(OpenRouter.CodeInterpreterServerTool)
        indirect case mcpServerTool(OpenRouter.McpServerTool)
        indirect case imageGenerationServerTool(OpenRouter.ImageGenerationServerTool)
        indirect case codexLocalShellTool(OpenRouter.CodexLocalShellTool)
        indirect case shellServerTool(OpenRouter.ShellServerTool)
        indirect case applyPatchServerTool(OpenRouter.ApplyPatchServerTool)
        indirect case customTool(OpenRouter.CustomTool)
        indirect case namespaceTool(OpenRouter.NamespaceTool)
        indirect case clockTool(OpenRouter.ClockTool)
        indirect case videoReadTool(OpenRouter.VideoReadTool)
        case other(JSON)
    }
}

extension OpenRouter.OpenResponsesResult {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension OpenRouter.OpenResponsesResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var inputTokensDetails: OpenRouter.OpenResponsesResult.Usage.InputTokensDetails
        public var outputTokens: Int64
        public var outputTokensDetails: OpenRouter.OpenResponsesResult.Usage.OutputTokensDetails
        public var totalTokens: Int64
        public var cost: Double?
        public var costDetails: OpenRouter.OpenResponsesResult.Usage.CostDetails?
        public var deferredToolsDetails: OpenRouter.DeferredToolsDetails?
        public var isByok: Bool?
        public var serverToolUseDetails: OpenRouter.ServerToolUseDetails?

        public init(
            inputTokens: Int64,
            inputTokensDetails: OpenRouter.OpenResponsesResult.Usage.InputTokensDetails,
            outputTokens: Int64,
            outputTokensDetails: OpenRouter.OpenResponsesResult.Usage.OutputTokensDetails,
            totalTokens: Int64,
            cost: Double? = nil,
            costDetails: OpenRouter.OpenResponsesResult.Usage.CostDetails? = nil,
            deferredToolsDetails: OpenRouter.DeferredToolsDetails? = nil,
            isByok: Bool? = nil,
            serverToolUseDetails: OpenRouter.ServerToolUseDetails? = nil
        ) {
            self.inputTokens = inputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokens = outputTokens
            self.outputTokensDetails = outputTokensDetails
            self.totalTokens = totalTokens
            self.cost = cost
            self.costDetails = costDetails
            self.deferredToolsDetails = deferredToolsDetails
            self.isByok = isByok
            self.serverToolUseDetails = serverToolUseDetails
        }
    }
}

extension OpenRouter.OpenResponsesResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPrograms: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenRouter.OpenResponsesResult.AccessPrograms.Cyber

        public init(cyber: OpenRouter.OpenResponsesResult.AccessPrograms.Cyber) {
            self.cyber = cyber
        }
    }
}

extension OpenRouter.OpenResponsesResult {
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

extension OpenRouter.OpenResponsesResult {
    public enum SafeguardResults: Hashable, Sendable, JSON.Coded {
        indirect case anthropicSafeguardResult(OpenRouter.AnthropicSafeguardResult)
        indirect case armorSafeguardResult(OpenRouter.ArmorSafeguardResult)
        case other(JSON)
    }
}
