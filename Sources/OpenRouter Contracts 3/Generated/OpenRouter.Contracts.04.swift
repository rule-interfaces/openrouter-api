public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Presets: Presets.Interface, Sendable {
        public protocol Interface {
            var chat: OpenRouterContracts3.Presets.Chat { get }
            var versions: OpenRouterContracts3.Presets.Versions { get }
            func list(_ query: OpenRouterContracts3.Presets.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListPresetsResponse
            func get(slug: String, _ query: OpenRouterContracts3.Presets.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse
            func delete(slug: String, _ query: OpenRouterContracts3.Presets.Request.DeleteQuery) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse
            func createFromMessages(
                slug: String,
                _ query: OpenRouterContracts3.Presets.Request.CreateFromMessagesQuery,
                _ request: OpenRouterContracts3.Presets.Request.CreateFromMessages
            ) async throws(OpenRouter.Failure) -> OpenRouter.CreatePresetFromInferenceResponse
            func createFromResponses(
                slug: String,
                _ query: OpenRouterContracts3.Presets.Request.CreateFromResponsesQuery,
                _ request: OpenRouterContracts3.Presets.Request.CreateFromResponses
            ) async throws(OpenRouter.Failure) -> OpenRouter.CreatePresetFromInferenceResponse
            func restore(slug: String, _ query: OpenRouterContracts3.Presets.Request.RestoreQuery) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse
        }
    }
}

extension OpenRouterContracts3.Presets: HTTP.Interface {}

extension OpenRouterContracts3.Presets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/presets"
        HTTP.Query.form(OpenRouterContracts3.Presets.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Presets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/presets"
        \.slug
        HTTP.Query.form(OpenRouterContracts3.Presets.Request.GetQuery.self)
    }
}

extension OpenRouterContracts3.Presets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/presets"
        \.slug
        HTTP.Query.form(OpenRouterContracts3.Presets.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts3.Presets.CreateFromMessages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/presets"
        \.slug
        "messages"
        HTTP.Query.form(OpenRouterContracts3.Presets.Request.CreateFromMessagesQuery.self)
        HTTP.Body.json(OpenRouterContracts3.Presets.Request.CreateFromMessages.self)
    }
}

extension OpenRouterContracts3.Presets.CreateFromResponses: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/presets"
        \.slug
        "responses"
        HTTP.Query.form(OpenRouterContracts3.Presets.Request.CreateFromResponsesQuery.self)
        HTTP.Body.json(OpenRouterContracts3.Presets.Request.CreateFromResponses.self)
    }
}

extension OpenRouterContracts3.Presets.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/presets"
        \.slug
        "restore"
        HTTP.Query.form(OpenRouterContracts3.Presets.Request.RestoreQuery.self)
    }
}

extension OpenRouterContracts3.Presets {
    public enum Request {}
}

extension OpenRouterContracts3.Presets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(offset: Int64? = nil, limit: Int64? = nil, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.offset = offset
            self.limit = limit
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.Presets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.Presets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.Presets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateFromMessagesQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.Presets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFromMessages: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var compaction: OpenRouter.AnthropicOnDemandCompaction?
        public var contextManagement: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement?
        public var deferredTools: OpenRouter.DeferredToolsControl?
        public var fallbacks: [OpenRouter.MessagesFallbackParam]?
        public var maxTokens: Int64?
        public var mcpServers: [OpenRouter.MessagesMcpServer]?
        public var messages: [OpenRouter.MessagesMessageParam]?
        public var metadata: OpenRouterContracts3.Presets.Request.CreateFromMessages.Metadata?
        public var models: [String]?
        public var outputConfig: OpenRouter.MessagesOutputConfig?
        public var plugins: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Plugins]?
        public var provider: OpenRouter.ProviderPreferences?
        public var route: OpenRouterContracts3.Presets.Request.CreateFromMessages.Route?
        public var safeguards: [OpenRouter.AnthropicSafeguard]?
        public var serviceTier: String?
        public var sessionId: String?
        public var speed: OpenRouterContracts3.Presets.Request.CreateFromMessages.Speed?
        public var stopSequences: [String]?
        public var stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]?
        public var stream: Bool?
        public var system: OpenRouterContracts3.Presets.Request.CreateFromMessages.System?
        public var temperature: Double?
        public var thinking: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking?
        public var toolChoice: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice?
        public var tools: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools]?
        public var topK: Int64?
        public var topP: Double?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            model: String,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            compaction: OpenRouter.AnthropicOnDemandCompaction? = nil,
            contextManagement: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement? = nil,
            deferredTools: OpenRouter.DeferredToolsControl? = nil,
            fallbacks: [OpenRouter.MessagesFallbackParam]? = nil,
            maxTokens: Int64? = nil,
            mcpServers: [OpenRouter.MessagesMcpServer]? = nil,
            messages: [OpenRouter.MessagesMessageParam]? = nil,
            metadata: OpenRouterContracts3.Presets.Request.CreateFromMessages.Metadata? = nil,
            models: [String]? = nil,
            outputConfig: OpenRouter.MessagesOutputConfig? = nil,
            plugins: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Plugins]? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            route: OpenRouterContracts3.Presets.Request.CreateFromMessages.Route? = nil,
            safeguards: [OpenRouter.AnthropicSafeguard]? = nil,
            serviceTier: String? = nil,
            sessionId: String? = nil,
            speed: OpenRouterContracts3.Presets.Request.CreateFromMessages.Speed? = nil,
            stopSequences: [String]? = nil,
            stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
            stream: Bool? = nil,
            system: OpenRouterContracts3.Presets.Request.CreateFromMessages.System? = nil,
            temperature: Double? = nil,
            thinking: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking? = nil,
            toolChoice: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice? = nil,
            tools: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools]? = nil,
            topK: Int64? = nil,
            topP: Double? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.cacheControl = cacheControl
            self.compaction = compaction
            self.contextManagement = contextManagement
            self.deferredTools = deferredTools
            self.fallbacks = fallbacks
            self.maxTokens = maxTokens
            self.mcpServers = mcpServers
            self.messages = messages
            self.metadata = metadata
            self.models = models
            self.outputConfig = outputConfig
            self.plugins = plugins
            self.provider = provider
            self.route = route
            self.safeguards = safeguards
            self.serviceTier = serviceTier
            self.sessionId = sessionId
            self.speed = speed
            self.stopSequences = stopSequences
            self.stopServerToolsWhen = stopServerToolsWhen
            self.stream = stream
            self.system = system
            self.temperature = temperature
            self.thinking = thinking
            self.toolChoice = toolChoice
            self.tools = tools
            self.topK = topK
            self.topP = topP
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts3.Presets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateFromResponsesQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.Presets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFromResponses: Hashable, Sendable, JSON.Coded {
        @Absent(OpenRouterContracts3.Presets.Request.CreateFromResponses.Store.`false`)
        public let store: OpenRouterContracts3.Presets.Request.CreateFromResponses.Store
        public var accessPrograms: OpenRouterContracts3.Presets.Request.CreateFromResponses.AccessPrograms?
        public var background: Bool?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var contextManagement: [OpenRouter.ResponsesContextManagement]?
        public var debug: OpenRouter.ChatDebugOptions?
        public var deferredTools: OpenRouter.DeferredToolsControl?
        public var frequencyPenalty: Double?
        public var imageConfig: [String: OpenRouterContracts3.Presets.Request.CreateFromResponses.ImageConfig]?
        public var include: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Include]?
        public var input: OpenRouter.Inputs?
        public var instructions: String?
        public var maxOutputTokens: Int64?
        public var maxToolCalls: Int64?
        public var metadata: [String: String]?
        public var modalities: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Modalities]?
        public var model: String?
        public var models: [String]?
        public var parallelToolCalls: Bool?
        public var plugins: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Plugins]?
        public var presencePenalty: Double?
        public var previousResponseId: JSON?
        public var prompt: OpenRouter.StoredPromptTemplate?
        public var promptCacheKey: String?
        public var promptCacheOptions: OpenRouter.PromptCacheOptions?
        public var provider: OpenRouter.ProviderPreferences?
        public var reasoning: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning?
        public var route: OpenRouterContracts3.Presets.Request.CreateFromResponses.Route?
        public var safetyIdentifier: String?
        public var serviceTier: OpenRouterContracts3.Presets.Request.CreateFromResponses.ServiceTier?
        public var sessionId: String?
        public var stop: OpenRouterContracts3.Presets.Request.CreateFromResponses.Stop?
        public var stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]?
        public var stream: Bool?
        public var temperature: Double?
        public var text: OpenRouter.TextExtendedConfig?
        public var toolChoice: OpenRouter.OpenAIResponsesToolChoice?
        public var tools: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools]?
        public var topK: Int64?
        public var topLogprobs: Int64?
        public var topP: Double?
        public var trace: OpenRouter.TraceConfig?
        public var truncation: OpenRouterContracts3.Presets.Request.CreateFromResponses.Truncation?
        public var user: String?

        @inline(never)
        public init(
            accessPrograms: OpenRouterContracts3.Presets.Request.CreateFromResponses.AccessPrograms? = nil,
            background: Bool? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            contextManagement: [OpenRouter.ResponsesContextManagement]? = nil,
            debug: OpenRouter.ChatDebugOptions? = nil,
            deferredTools: OpenRouter.DeferredToolsControl? = nil,
            frequencyPenalty: Double? = nil,
            imageConfig: [String: OpenRouterContracts3.Presets.Request.CreateFromResponses.ImageConfig]? = nil,
            include: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Include]? = nil,
            input: OpenRouter.Inputs? = nil,
            instructions: String? = nil,
            maxOutputTokens: Int64? = nil,
            maxToolCalls: Int64? = nil,
            metadata: [String: String]? = nil,
            modalities: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Modalities]? = nil,
            model: String? = nil,
            models: [String]? = nil,
            parallelToolCalls: Bool? = nil,
            plugins: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Plugins]? = nil,
            presencePenalty: Double? = nil,
            previousResponseId: JSON? = nil,
            prompt: OpenRouter.StoredPromptTemplate? = nil,
            promptCacheKey: String? = nil,
            promptCacheOptions: OpenRouter.PromptCacheOptions? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            reasoning: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning? = nil,
            route: OpenRouterContracts3.Presets.Request.CreateFromResponses.Route? = nil,
            safetyIdentifier: String? = nil,
            serviceTier: OpenRouterContracts3.Presets.Request.CreateFromResponses.ServiceTier? = nil,
            sessionId: String? = nil,
            stop: OpenRouterContracts3.Presets.Request.CreateFromResponses.Stop? = nil,
            stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
            stream: Bool? = nil,
            temperature: Double? = nil,
            text: OpenRouter.TextExtendedConfig? = nil,
            toolChoice: OpenRouter.OpenAIResponsesToolChoice? = nil,
            tools: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools]? = nil,
            topK: Int64? = nil,
            topLogprobs: Int64? = nil,
            topP: Double? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            truncation: OpenRouterContracts3.Presets.Request.CreateFromResponses.Truncation? = nil,
            user: String? = nil
        ) {
            self.accessPrograms = accessPrograms
            self.background = background
            self.cacheControl = cacheControl
            self.contextManagement = contextManagement
            self.debug = debug
            self.deferredTools = deferredTools
            self.frequencyPenalty = frequencyPenalty
            self.imageConfig = imageConfig
            self.include = include
            self.input = input
            self.instructions = instructions
            self.maxOutputTokens = maxOutputTokens
            self.maxToolCalls = maxToolCalls
            self.metadata = metadata
            self.modalities = modalities
            self.model = model
            self.models = models
            self.parallelToolCalls = parallelToolCalls
            self.plugins = plugins
            self.presencePenalty = presencePenalty
            self.previousResponseId = previousResponseId
            self.prompt = prompt
            self.promptCacheKey = promptCacheKey
            self.promptCacheOptions = promptCacheOptions
            self.provider = provider
            self.reasoning = reasoning
            self.route = route
            self.safetyIdentifier = safetyIdentifier
            self.serviceTier = serviceTier
            self.sessionId = sessionId
            self.stop = stop
            self.stopServerToolsWhen = stopServerToolsWhen
            self.stream = stream
            self.temperature = temperature
            self.text = text
            self.toolChoice = toolChoice
            self.tools = tools
            self.topK = topK
            self.topLogprobs = topLogprobs
            self.topP = topP
            self.trace = trace
            self.truncation = truncation
            self.user = user
            self.store = .`false`
        }

        private init(
            store: OpenRouterContracts3.Presets.Request.CreateFromResponses.Store,
            accessPrograms: OpenRouterContracts3.Presets.Request.CreateFromResponses.AccessPrograms?,
            background: Bool?,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            contextManagement: [OpenRouter.ResponsesContextManagement]?,
            debug: OpenRouter.ChatDebugOptions?,
            deferredTools: OpenRouter.DeferredToolsControl?,
            frequencyPenalty: Double?,
            imageConfig: [String: OpenRouterContracts3.Presets.Request.CreateFromResponses.ImageConfig]?,
            include: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Include]?,
            input: OpenRouter.Inputs?,
            instructions: String?,
            maxOutputTokens: Int64?,
            maxToolCalls: Int64?,
            metadata: [String: String]?,
            modalities: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Modalities]?,
            model: String?,
            models: [String]?,
            parallelToolCalls: Bool?,
            plugins: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Plugins]?,
            presencePenalty: Double?,
            previousResponseId: JSON?,
            prompt: OpenRouter.StoredPromptTemplate?,
            promptCacheKey: String?,
            promptCacheOptions: OpenRouter.PromptCacheOptions?,
            provider: OpenRouter.ProviderPreferences?,
            reasoning: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning?,
            route: OpenRouterContracts3.Presets.Request.CreateFromResponses.Route?,
            safetyIdentifier: String?,
            serviceTier: OpenRouterContracts3.Presets.Request.CreateFromResponses.ServiceTier?,
            sessionId: String?,
            stop: OpenRouterContracts3.Presets.Request.CreateFromResponses.Stop?,
            stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]?,
            stream: Bool?,
            temperature: Double?,
            text: OpenRouter.TextExtendedConfig?,
            toolChoice: OpenRouter.OpenAIResponsesToolChoice?,
            tools: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools]?,
            topK: Int64?,
            topLogprobs: Int64?,
            topP: Double?,
            trace: OpenRouter.TraceConfig?,
            truncation: OpenRouterContracts3.Presets.Request.CreateFromResponses.Truncation?,
            user: String?
        ) {
            self.store = store
            self.accessPrograms = accessPrograms
            self.background = background
            self.cacheControl = cacheControl
            self.contextManagement = contextManagement
            self.debug = debug
            self.deferredTools = deferredTools
            self.frequencyPenalty = frequencyPenalty
            self.imageConfig = imageConfig
            self.include = include
            self.input = input
            self.instructions = instructions
            self.maxOutputTokens = maxOutputTokens
            self.maxToolCalls = maxToolCalls
            self.metadata = metadata
            self.modalities = modalities
            self.model = model
            self.models = models
            self.parallelToolCalls = parallelToolCalls
            self.plugins = plugins
            self.presencePenalty = presencePenalty
            self.previousResponseId = previousResponseId
            self.prompt = prompt
            self.promptCacheKey = promptCacheKey
            self.promptCacheOptions = promptCacheOptions
            self.provider = provider
            self.reasoning = reasoning
            self.route = route
            self.safetyIdentifier = safetyIdentifier
            self.serviceTier = serviceTier
            self.sessionId = sessionId
            self.stop = stop
            self.stopServerToolsWhen = stopServerToolsWhen
            self.stream = stream
            self.temperature = temperature
            self.text = text
            self.toolChoice = toolChoice
            self.tools = tools
            self.topK = topK
            self.topLogprobs = topLogprobs
            self.topP = topP
            self.trace = trace
            self.truncation = truncation
            self.user = user
        }
    }
}

extension OpenRouterContracts3.Presets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.ClearToolInputs {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.Trigger {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_tokens") { return .anthropicInputTokensTrigger(try OpenRouter.AnthropicInputTokensTrigger.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_uses") { return .anthropicToolUsesTrigger(try OpenRouter.AnthropicToolUsesTrigger.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicInputTokensTrigger(let value): try OpenRouter.AnthropicInputTokensTrigger.coder.json(value)
                case .anthropicToolUsesTrigger(let value): try OpenRouter.AnthropicToolUsesTrigger.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919 {
    public enum ClearToolInputs: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case list([String])
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919 {
    public enum Trigger: Hashable, Sendable, JSON.Coded {
        indirect case anthropicInputTokensTrigger(OpenRouter.AnthropicInputTokensTrigger)
        indirect case anthropicToolUsesTrigger(OpenRouter.AnthropicToolUsesTrigger)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clearToolUses20250919 = "clear_tool_uses_20250919"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep.All.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep.All {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("thinking_turns") { return .anthropicThinkingTurns(try OpenRouter.AnthropicThinkingTurns.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("all") {
                    return .all(try OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep.All.coder.parse(json: json))
                }
                if json.isString && [.string("all")].contains(json) { return .all2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicThinkingTurns(let value): try OpenRouter.AnthropicThinkingTurns.coder.json(value)
                case .all(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep.All.coder.json(value)
                case .all2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep.All.TypeValue

        public init() {
            self.type = .all
        }

        private init(type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep.All.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015 {
    public enum Keep: Hashable, Sendable, JSON.Coded {
        indirect case anthropicThinkingTurns(OpenRouter.AnthropicThinkingTurns)
        indirect case all(OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep.All)
        indirect case all2(String)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clearThinking20251015 = "clear_thinking_20251015"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.Trigger.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.Trigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputTokens = "input_tokens"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.Trigger.TypeValue
        public var value: Int64

        public init(value: Int64) {
            self.value = value
            self.type = .inputTokens
        }

        private init(type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.Trigger.TypeValue, value: Int64) {
            self.type = type
            self.value = value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compact20260112 = "compact_20260112"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("clear_tool_uses_20250919") {
                    return .clearToolUses20250919(try OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("clear_thinking_20251015") {
                    return .clearThinking20251015(try OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("compact_20260112") {
                    return .compact20260112(try OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clearToolUses20250919(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.coder.json(value)
                case .clearThinking20251015(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.coder.json(value)
                case .compact20260112(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearToolUses20250919: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.TypeValue
        public var clearAtLeast: OpenRouter.AnthropicInputTokensClearAtLeast?
        public var clearToolInputs: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.ClearToolInputs?
        public var excludeTools: [String]?
        public var keep: OpenRouter.AnthropicToolUsesKeep?
        public var trigger: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.Trigger?

        public init(
            clearAtLeast: OpenRouter.AnthropicInputTokensClearAtLeast? = nil,
            clearToolInputs: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.ClearToolInputs? = nil,
            excludeTools: [String]? = nil,
            keep: OpenRouter.AnthropicToolUsesKeep? = nil,
            trigger: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.Trigger? = nil
        ) {
            self.clearAtLeast = clearAtLeast
            self.clearToolInputs = clearToolInputs
            self.excludeTools = excludeTools
            self.keep = keep
            self.trigger = trigger
            self.type = .clearToolUses20250919
        }

        private init(
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.TypeValue,
            clearAtLeast: OpenRouter.AnthropicInputTokensClearAtLeast?,
            clearToolInputs: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.ClearToolInputs?,
            excludeTools: [String]?,
            keep: OpenRouter.AnthropicToolUsesKeep?,
            trigger: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919.Trigger?
        ) {
            self.type = type
            self.clearAtLeast = clearAtLeast
            self.clearToolInputs = clearToolInputs
            self.excludeTools = excludeTools
            self.keep = keep
            self.trigger = trigger
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearThinking20251015: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.TypeValue
        public var keep: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep?

        public init(keep: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep? = nil) {
            self.keep = keep
            self.type = .clearThinking20251015
        }

        private init(
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.TypeValue,
            keep: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015.Keep?
        ) {
            self.type = type
            self.keep = keep
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compact20260112: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.TypeValue
        public var instructions: String?
        public var pauseAfterCompaction: Bool?
        public var trigger: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.Trigger?

        public init(
            instructions: String? = nil,
            pauseAfterCompaction: Bool? = nil,
            trigger: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.Trigger? = nil
        ) {
            self.instructions = instructions
            self.pauseAfterCompaction = pauseAfterCompaction
            self.trigger = trigger
            self.type = .compact20260112
        }

        private init(
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.TypeValue,
            instructions: String?,
            pauseAfterCompaction: Bool?,
            trigger: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112.Trigger?
        ) {
            self.type = type
            self.instructions = instructions
            self.pauseAfterCompaction = pauseAfterCompaction
            self.trigger = trigger
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement {
    public enum Edits: Hashable, Sendable, JSON.Coded {
        indirect case clearToolUses20250919(OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearToolUses20250919)
        indirect case clearThinking20251015(OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.ClearThinking20251015)
        indirect case compact20260112(OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits.Compact20260112)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Plugins {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["id"] == .string("alignment") { return .alignmentPlugin(try OpenRouter.AlignmentPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("auto-router") { return .autoRouterPlugin(try OpenRouter.AutoRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("auto-beta-router") { return .autoBetaRouterPlugin(try OpenRouter.AutoBetaRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("moderation") { return .moderationPlugin(try OpenRouter.ModerationPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("web") { return .webSearchPlugin(try OpenRouter.WebSearchPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("web-fetch") { return .webFetchPlugin(try OpenRouter.WebFetchPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("file-parser") { return .fileParserPlugin(try OpenRouter.FileParserPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("response-healing") { return .responseHealingPlugin(try OpenRouter.ResponseHealingPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("context-compression") { return .contextCompressionPlugin(try OpenRouter.ContextCompressionPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("pareto-router") { return .paretoRouterPlugin(try OpenRouter.ParetoRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("fusion") { return .fusionPlugin(try OpenRouter.FusionPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("switchyard-router") { return .switchyardRouterPlugin(try OpenRouter.SwitchyardRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("jev-router") { return .jevRouterPlugin(try OpenRouter.JevRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("armor") { return .armorPlugin(try OpenRouter.ArmorPlugin.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoRouterPlugin(let value): try OpenRouter.AutoRouterPlugin.coder.json(value)
                case .autoBetaRouterPlugin(let value): try OpenRouter.AutoBetaRouterPlugin.coder.json(value)
                case .moderationPlugin(let value): try OpenRouter.ModerationPlugin.coder.json(value)
                case .webSearchPlugin(let value): try OpenRouter.WebSearchPlugin.coder.json(value)
                case .webFetchPlugin(let value): try OpenRouter.WebFetchPlugin.coder.json(value)
                case .fileParserPlugin(let value): try OpenRouter.FileParserPlugin.coder.json(value)
                case .responseHealingPlugin(let value): try OpenRouter.ResponseHealingPlugin.coder.json(value)
                case .contextCompressionPlugin(let value): try OpenRouter.ContextCompressionPlugin.coder.json(value)
                case .paretoRouterPlugin(let value): try OpenRouter.ParetoRouterPlugin.coder.json(value)
                case .fusionPlugin(let value): try OpenRouter.FusionPlugin.coder.json(value)
                case .switchyardRouterPlugin(let value): try OpenRouter.SwitchyardRouterPlugin.coder.json(value)
                case .jevRouterPlugin(let value): try OpenRouter.JevRouterPlugin.coder.json(value)
                case .alignmentPlugin(let value): try OpenRouter.AlignmentPlugin.coder.json(value)
                case .armorPlugin(let value): try OpenRouter.ArmorPlugin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Route {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fallback": .fallback
            case "sort": .sort
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fallback: "fallback"
        case .sort: "sort"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Speed {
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

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.System {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.AnthropicTextBlockParam.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.AnthropicTextBlockParam.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.Display {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "summarized": .summarized
            case "omitted": .omitted
            case "updates": .updates
            case "titles": .titles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .summarized: "summarized"
        case .omitted: "omitted"
        case .updates: "updates"
        case .titles: "titles"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled {
    public enum Display: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case summarized
        case omitted
        case updates
        case titles
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Disabled.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Disabled {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.Display {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "summarized": .summarized
            case "omitted": .omitted
            case "updates": .updates
            case "titles": .titles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .summarized: "summarized"
        case .omitted: "omitted"
        case .updates: "updates"
        case .titles: "titles"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive {
    public enum Display: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case summarized
        case omitted
        case updates
        case titles
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adaptive
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.BetweenTools.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.BetweenTools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case betweenTools = "between_tools"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("enabled") { return .enabled(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("disabled") { return .disabled(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Disabled.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("adaptive") { return .adaptive(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("between_tools") {
                    return .betweenTools(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.BetweenTools.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .enabled(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.coder.json(value)
                case .disabled(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Disabled.coder.json(value)
                case .adaptive(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.coder.json(value)
                case .betweenTools(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.BetweenTools.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enabled: Hashable, Sendable, JSON.Coded {
        public var budgetTokens: Int64
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.TypeValue
        public var blockBinding: OpenRouter.AnthropicThinkingBlockBinding?
        public var display: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.Display?

        public init(
            budgetTokens: Int64,
            blockBinding: OpenRouter.AnthropicThinkingBlockBinding? = nil,
            display: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.Display? = nil
        ) {
            self.budgetTokens = budgetTokens
            self.blockBinding = blockBinding
            self.display = display
            self.type = .enabled
        }

        private init(
            budgetTokens: Int64,
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.TypeValue,
            blockBinding: OpenRouter.AnthropicThinkingBlockBinding?,
            display: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled.Display?
        ) {
            self.budgetTokens = budgetTokens
            self.type = type
            self.blockBinding = blockBinding
            self.display = display
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disabled: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Disabled.TypeValue

        public init() {
            self.type = .disabled
        }

        private init(type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Disabled.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Adaptive: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.TypeValue
        public var blockBinding: OpenRouter.AnthropicThinkingBlockBinding?
        public var display: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.Display?

        public init(blockBinding: OpenRouter.AnthropicThinkingBlockBinding? = nil, display: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.Display? = nil) {
            self.blockBinding = blockBinding
            self.display = display
            self.type = .adaptive
        }

        private init(
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.TypeValue,
            blockBinding: OpenRouter.AnthropicThinkingBlockBinding?,
            display: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive.Display?
        ) {
            self.type = type
            self.blockBinding = blockBinding
            self.display = display
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetweenTools: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.BetweenTools.TypeValue

        public init() {
            self.type = .betweenTools
        }

        private init(type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.BetweenTools.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Auto.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Auto {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.`Any`.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.`Any` {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case any
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.None.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.None {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Tool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Tool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tool") { return .tool(try OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Tool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auto") { return .auto(try OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Auto.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("any") { return .any(try OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.`Any`.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("none") { return .none(try OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.None.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Auto.coder.json(value)
                case .any(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.`Any`.coder.json(value)
                case .none(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.None.coder.json(value)
                case .tool(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Tool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auto: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Auto.TypeValue
        public var disableParallelToolUse: Bool?

        public init(disableParallelToolUse: Bool? = nil) {
            self.disableParallelToolUse = disableParallelToolUse
            self.type = .auto
        }

        private init(type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Auto.TypeValue, disableParallelToolUse: Bool?) {
            self.type = type
            self.disableParallelToolUse = disableParallelToolUse
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct `Any`: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.`Any`.TypeValue
        public var disableParallelToolUse: Bool?

        public init(disableParallelToolUse: Bool? = nil) {
            self.disableParallelToolUse = disableParallelToolUse
            self.type = .any
        }

        private init(type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.`Any`.TypeValue, disableParallelToolUse: Bool?) {
            self.type = type
            self.disableParallelToolUse = disableParallelToolUse
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct None: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.None.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.None.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Tool.TypeValue
        public var disableParallelToolUse: Bool?

        public init(name: String, disableParallelToolUse: Bool? = nil) {
            self.name = name
            self.disableParallelToolUse = disableParallelToolUse
            self.type = .tool
        }

        private init(name: String, type: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Tool.TypeValue, disableParallelToolUse: Bool?) {
            self.name = name
            self.type = type
            self.disableParallelToolUse = disableParallelToolUse
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Custom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputSchema: Hashable, Sendable, JSON.Coded {
        public var properties: JSON?
        public var required: [String]?
        public var type: String?
        @Rest
        public var additional: [String: JSON]

        public init(properties: JSON? = nil, required: [String]? = nil, type: String? = nil, additional: [String: JSON] = [:]) {
            self.properties = properties
            self.required = required
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bash
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bash20250124 = "bash_20250124"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strReplaceEditor = "str_replace_editor"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textEditor20250124 = "text_editor_20250124"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch20250305 = "web_search_20250305"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "code_execution_20250825": .codeExecution20250825
            case "code_execution_20260120": .codeExecution20260120
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .codeExecution20250825: "code_execution_20250825"
        case .codeExecution20260120: "code_execution_20260120"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209 {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case codeExecution20250825
        case codeExecution20260120
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch20260209 = "web_search_20260209"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "code_execution_20250825": .codeExecution20250825
            case "code_execution_20260120": .codeExecution20260120
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .codeExecution20250825: "code_execution_20250825"
        case .codeExecution20260120: "code_execution_20260120"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301 {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case codeExecution20250825
        case codeExecution20260120
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advisor
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advisor20260301 = "advisor_20260301"
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["name"] == .string("advisor") && json["type"] == .string("advisor_20260301") {
                    return .advisor20260301(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("bash") && json["type"] == .string("bash_20250124") {
                    return .bash20250124(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("str_replace_editor") && json["type"] == .string("text_editor_20250124") {
                    return .textEditor20250124(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("web_search") && json["type"] == .string("web_search_20250305") {
                    return .webSearch20250305(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("web_search") && json["type"] == .string("web_search_20260209") {
                    return .webSearch20260209(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("tool_search_tool_bm25") { return .anthropicToolSearchToolBm25(try OpenRouter.AnthropicToolSearchToolBm25.coder.parse(json: json)) }
                if json.isObject && json["name"] == .string("tool_search_tool_regex") { return .anthropicToolSearchToolRegex(try OpenRouter.AnthropicToolSearchToolRegex.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:bash") { return .bashServerTool(try OpenRouter.BashServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:datetime") { return .datetimeServerTool(try OpenRouter.DatetimeServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:image_generation") {
                    return .imageGenerationServerToolOpenRouter(try OpenRouter.ImageGenerationServerToolOpenRouter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:experimental__search_models") {
                    return .messagesSearchModelsServerTool(try OpenRouter.MessagesSearchModelsServerTool.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:web_fetch") { return .webFetchServerTool(try OpenRouter.WebFetchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:web_search") { return .openRouterWebSearchServerTool(try OpenRouter.OpenRouterWebSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:shell") { return .shellServerToolOpenRouter(try OpenRouter.ShellServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:tool_search") { return .toolSearchServerTool(try OpenRouter.ToolSearchServerTool.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["name", "input_schema"]) { return .custom(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Custom.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type"]) { return .object(try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .custom(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Custom.coder.json(value)
                case .bash20250124(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124.coder.json(value)
                case .textEditor20250124(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124.coder.json(value)
                case .webSearch20250305(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305.coder.json(value)
                case .webSearch20260209(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.coder.json(value)
                case .advisor20260301(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.coder.json(value)
                case .bashServerTool(let value): try OpenRouter.BashServerTool.coder.json(value)
                case .datetimeServerTool(let value): try OpenRouter.DatetimeServerTool.coder.json(value)
                case .imageGenerationServerToolOpenRouter(let value): try OpenRouter.ImageGenerationServerToolOpenRouter.coder.json(value)
                case .messagesSearchModelsServerTool(let value): try OpenRouter.MessagesSearchModelsServerTool.coder.json(value)
                case .webFetchServerTool(let value): try OpenRouter.WebFetchServerTool.coder.json(value)
                case .openRouterWebSearchServerTool(let value): try OpenRouter.OpenRouterWebSearchServerTool.coder.json(value)
                case .object(let value): try OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Object.coder.json(value)
                case .anthropicToolSearchToolBm25(let value): try OpenRouter.AnthropicToolSearchToolBm25.coder.json(value)
                case .anthropicToolSearchToolRegex(let value): try OpenRouter.AnthropicToolSearchToolRegex.coder.json(value)
                case .shellServerToolOpenRouter(let value): try OpenRouter.ShellServerToolOpenRouter.coder.json(value)
                case .toolSearchServerTool(let value): try OpenRouter.ToolSearchServerTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var inputSchema: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Custom.InputSchema
        public var name: String
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var deferLoading: Bool?
        public var description: String?
        public var strict: Bool?
        public var type: String?

        public init(
            inputSchema: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Custom.InputSchema,
            name: String,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            deferLoading: Bool? = nil,
            description: String? = nil,
            strict: Bool? = nil,
            type: String? = nil
        ) {
            self.inputSchema = inputSchema
            self.name = name
            self.cacheControl = cacheControl
            self.deferLoading = deferLoading
            self.description = description
            self.strict = strict
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bash20250124: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124.Name
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.cacheControl = cacheControl
            self.name = .bash
            self.type = .bash20250124
        }

        private init(
            name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124.Name,
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?
        ) {
            self.name = name
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextEditor20250124: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124.Name
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.cacheControl = cacheControl
            self.name = .strReplaceEditor
            self.type = .textEditor20250124
        }

        private init(
            name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124.Name,
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?
        ) {
            self.name = name
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearch20250305: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305.Name
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305.TypeValue
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var maxUses: Int64?
        public var userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?

        public init(
            allowedDomains: [String]? = nil,
            blockedDomains: [String]? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            maxUses: Int64? = nil,
            userLocation: OpenRouter.AnthropicWebSearchToolUserLocation? = nil
        ) {
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.cacheControl = cacheControl
            self.maxUses = maxUses
            self.userLocation = userLocation
            self.name = .webSearch
            self.type = .webSearch20250305
        }

        private init(
            name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305.Name,
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305.TypeValue,
            allowedDomains: [String]?,
            blockedDomains: [String]?,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            maxUses: Int64?,
            userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?
        ) {
            self.name = name
            self.type = type
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.cacheControl = cacheControl
            self.maxUses = maxUses
            self.userLocation = userLocation
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearch20260209: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.Name
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.TypeValue
        public var allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.AllowedCallers]?
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var maxUses: Int64?
        public var userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?

        public init(
            allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.AllowedCallers]? = nil,
            allowedDomains: [String]? = nil,
            blockedDomains: [String]? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            maxUses: Int64? = nil,
            userLocation: OpenRouter.AnthropicWebSearchToolUserLocation? = nil
        ) {
            self.allowedCallers = allowedCallers
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.cacheControl = cacheControl
            self.maxUses = maxUses
            self.userLocation = userLocation
            self.name = .webSearch
            self.type = .webSearch20260209
        }

        private init(
            name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.Name,
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.TypeValue,
            allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209.AllowedCallers]?,
            allowedDomains: [String]?,
            blockedDomains: [String]?,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            maxUses: Int64?,
            userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?
        ) {
            self.name = name
            self.type = type
            self.allowedCallers = allowedCallers
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.cacheControl = cacheControl
            self.maxUses = maxUses
            self.userLocation = userLocation
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Advisor20260301: Hashable, Sendable, JSON.Coded {
        public var model: String
        public let name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.Name
        public let type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.TypeValue
        public var allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.AllowedCallers]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var caching: OpenRouter.AnthropicCacheControlDirective?
        public var deferLoading: Bool?
        public var maxUses: Int64?

        public init(
            model: String,
            allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.AllowedCallers]? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            caching: OpenRouter.AnthropicCacheControlDirective? = nil,
            deferLoading: Bool? = nil,
            maxUses: Int64? = nil
        ) {
            self.model = model
            self.allowedCallers = allowedCallers
            self.cacheControl = cacheControl
            self.caching = caching
            self.deferLoading = deferLoading
            self.maxUses = maxUses
            self.name = .advisor
            self.type = .advisor20260301
        }

        private init(
            model: String,
            name: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.Name,
            type: OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.TypeValue,
            allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301.AllowedCallers]?,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            caching: OpenRouter.AnthropicCacheControlDirective?,
            deferLoading: Bool?,
            maxUses: Int64?
        ) {
            self.model = model
            self.name = name
            self.type = type
            self.allowedCallers = allowedCallers
            self.cacheControl = cacheControl
            self.caching = caching
            self.deferLoading = deferLoading
            self.maxUses = maxUses
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextManagement: Hashable, Sendable, JSON.Coded {
        public var edits: [OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits]?

        public init(edits: [OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement.Edits]? = nil) {
            self.edits = edits
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var userId: String?

        public init(userId: String? = nil) {
            self.userId = userId
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    public enum Plugins: Hashable, Sendable, JSON.Coded {
        indirect case autoRouterPlugin(OpenRouter.AutoRouterPlugin)
        indirect case autoBetaRouterPlugin(OpenRouter.AutoBetaRouterPlugin)
        indirect case moderationPlugin(OpenRouter.ModerationPlugin)
        indirect case webSearchPlugin(OpenRouter.WebSearchPlugin)
        indirect case webFetchPlugin(OpenRouter.WebFetchPlugin)
        indirect case fileParserPlugin(OpenRouter.FileParserPlugin)
        indirect case responseHealingPlugin(OpenRouter.ResponseHealingPlugin)
        indirect case contextCompressionPlugin(OpenRouter.ContextCompressionPlugin)
        indirect case paretoRouterPlugin(OpenRouter.ParetoRouterPlugin)
        indirect case fusionPlugin(OpenRouter.FusionPlugin)
        indirect case switchyardRouterPlugin(OpenRouter.SwitchyardRouterPlugin)
        indirect case jevRouterPlugin(OpenRouter.JevRouterPlugin)
        indirect case alignmentPlugin(OpenRouter.AlignmentPlugin)
        indirect case armorPlugin(OpenRouter.ArmorPlugin)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    public enum Route: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fallback
        case sort
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    public enum Speed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fast
        case standard
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    public enum System: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.AnthropicTextBlockParam])
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    public enum Thinking: Hashable, Sendable, JSON.Coded {
        indirect case enabled(OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Enabled)
        indirect case disabled(OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Disabled)
        indirect case adaptive(OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.Adaptive)
        indirect case betweenTools(OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking.BetweenTools)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case auto(OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Auto)
        indirect case any(OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.`Any`)
        indirect case none(OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.None)
        indirect case tool(OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice.Tool)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromMessages {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case custom(OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Custom)
        indirect case bash20250124(OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Bash20250124)
        indirect case textEditor20250124(OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.TextEditor20250124)
        indirect case webSearch20250305(OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20250305)
        indirect case webSearch20260209(OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.WebSearch20260209)
        indirect case advisor20260301(OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Advisor20260301)
        indirect case bashServerTool(OpenRouter.BashServerTool)
        indirect case datetimeServerTool(OpenRouter.DatetimeServerTool)
        indirect case imageGenerationServerToolOpenRouter(OpenRouter.ImageGenerationServerToolOpenRouter)
        indirect case messagesSearchModelsServerTool(OpenRouter.MessagesSearchModelsServerTool)
        indirect case webFetchServerTool(OpenRouter.WebFetchServerTool)
        indirect case openRouterWebSearchServerTool(OpenRouter.OpenRouterWebSearchServerTool)
        indirect case object(OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools.Object)
        indirect case anthropicToolSearchToolBm25(OpenRouter.AnthropicToolSearchToolBm25)
        indirect case anthropicToolSearchToolRegex(OpenRouter.AnthropicToolSearchToolRegex)
        indirect case shellServerToolOpenRouter(OpenRouter.ShellServerToolOpenRouter)
        indirect case toolSearchServerTool(OpenRouter.ToolSearchServerTool)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.AccessPrograms.Cyber {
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

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.AccessPrograms {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case daybreakBlue
        case daybreakRed
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.ImageConfig {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file_search_call.results": .fileSearchCallResults
            case "message.input_image.image_url": .messageInputImageImageUrl
            case "computer_call_output.output.image_url": .computerCallOutputOutputImageUrl
            case "reasoning.encrypted_content": .reasoningEncryptedContent
            case "output.encrypted_content": .outputEncryptedContent
            case "code_interpreter_call.outputs": .codeInterpreterCallOutputs
            case "web_search_call.results": .webSearchCallResults
            case "web_search_call.action.sources": .webSearchCallActionSources
            case "message.output_text.logprobs": .messageOutputTextLogprobs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileSearchCallResults: "file_search_call.results"
        case .messageInputImageImageUrl: "message.input_image.image_url"
        case .computerCallOutputOutputImageUrl: "computer_call_output.output.image_url"
        case .reasoningEncryptedContent: "reasoning.encrypted_content"
        case .outputEncryptedContent: "output.encrypted_content"
        case .codeInterpreterCallOutputs: "code_interpreter_call.outputs"
        case .webSearchCallResults: "web_search_call.results"
        case .webSearchCallActionSources: "web_search_call.action.sources"
        case .messageOutputTextLogprobs: "message.output_text.logprobs"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Modalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Plugins {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["id"] == .string("alignment") { return .alignmentPlugin(try OpenRouter.AlignmentPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("auto-router") { return .autoRouterPlugin(try OpenRouter.AutoRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("auto-beta-router") { return .autoBetaRouterPlugin(try OpenRouter.AutoBetaRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("moderation") { return .moderationPlugin(try OpenRouter.ModerationPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("web") { return .webSearchPlugin(try OpenRouter.WebSearchPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("web-fetch") { return .webFetchPlugin(try OpenRouter.WebFetchPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("file-parser") { return .fileParserPlugin(try OpenRouter.FileParserPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("response-healing") { return .responseHealingPlugin(try OpenRouter.ResponseHealingPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("context-compression") { return .contextCompressionPlugin(try OpenRouter.ContextCompressionPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("pareto-router") { return .paretoRouterPlugin(try OpenRouter.ParetoRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("fusion") { return .fusionPlugin(try OpenRouter.FusionPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("switchyard-router") { return .switchyardRouterPlugin(try OpenRouter.SwitchyardRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("jev-router") { return .jevRouterPlugin(try OpenRouter.JevRouterPlugin.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("armor") { return .armorPlugin(try OpenRouter.ArmorPlugin.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoRouterPlugin(let value): try OpenRouter.AutoRouterPlugin.coder.json(value)
                case .autoBetaRouterPlugin(let value): try OpenRouter.AutoBetaRouterPlugin.coder.json(value)
                case .moderationPlugin(let value): try OpenRouter.ModerationPlugin.coder.json(value)
                case .webSearchPlugin(let value): try OpenRouter.WebSearchPlugin.coder.json(value)
                case .webFetchPlugin(let value): try OpenRouter.WebFetchPlugin.coder.json(value)
                case .fileParserPlugin(let value): try OpenRouter.FileParserPlugin.coder.json(value)
                case .responseHealingPlugin(let value): try OpenRouter.ResponseHealingPlugin.coder.json(value)
                case .contextCompressionPlugin(let value): try OpenRouter.ContextCompressionPlugin.coder.json(value)
                case .paretoRouterPlugin(let value): try OpenRouter.ParetoRouterPlugin.coder.json(value)
                case .fusionPlugin(let value): try OpenRouter.FusionPlugin.coder.json(value)
                case .switchyardRouterPlugin(let value): try OpenRouter.SwitchyardRouterPlugin.coder.json(value)
                case .jevRouterPlugin(let value): try OpenRouter.JevRouterPlugin.coder.json(value)
                case .alignmentPlugin(let value): try OpenRouter.AlignmentPlugin.coder.json(value)
                case .armorPlugin(let value): try OpenRouter.ArmorPlugin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "all_turns": .allTurns
            case "current_turn": .currentTurn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .allTurns: "all_turns"
        case .currentTurn: "current_turn"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max": .max
            case "xhigh": .xhigh
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "minimal": .minimal
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "max"
        case .xhigh: "xhigh"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .minimal: "minimal"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Summary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case allTurns
        case currentTurn
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case xhigh
        case high
        case medium
        case low
        case minimal
        case none
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case pro
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Route {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fallback": .fallback
            case "sort": .sort
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fallback: "fallback"
        case .sort: "sort"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            case "fast": .fast
            case "flex": .flex
            case "priority": .priority
            case "scale": .scale
            case "ultrafast": .ultrafast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .fast: "fast"
        case .flex: "flex"
        case .priority: "priority"
        case .scale: "scale"
        case .ultrafast: "ultrafast"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Stop {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Store {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.AllowedCallers {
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

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["execution"] == .string("client") && json["type"] == .string("video_read") { return .videoReadTool(try OpenRouter.VideoReadTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_use_preview") { return .computerUseServerTool(try OpenRouter.ComputerUseServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("namespace") { return .namespaceTool(try OpenRouter.NamespaceTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .function(try OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .fileSearchServerTool(try OpenRouter.FileSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .codeInterpreterServerTool(try OpenRouter.CodeInterpreterServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .mcpServerTool(try OpenRouter.McpServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customTool(try OpenRouter.CustomTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:mcp") { return .mcpServerToolOpenRouter(try OpenRouter.McpServerToolOpenRouter.coder.parse(json: json)) }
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
                if json.isObject && json["type"] == .string("openrouter:advisor") { return .advisorServerToolOpenRouter(try OpenRouter.AdvisorServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:subagent") { return .subagentServerToolOpenRouter(try OpenRouter.SubagentServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:datetime") { return .datetimeServerTool(try OpenRouter.DatetimeServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:files") { return .filesServerTool(try OpenRouter.FilesServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:fusion") { return .fusionServerToolOpenRouter(try OpenRouter.FusionServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:image_generation") {
                    return .imageGenerationServerToolOpenRouter(try OpenRouter.ImageGenerationServerToolOpenRouter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:experimental__search_models") {
                    return .searchModelsServerToolOpenRouter(try OpenRouter.SearchModelsServerToolOpenRouter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:web_fetch") { return .webFetchServerTool(try OpenRouter.WebFetchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:web_search") { return .webSearchServerToolOpenRouter(try OpenRouter.WebSearchServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:apply_patch") { return .applyPatchServerToolOpenRouter(try OpenRouter.ApplyPatchServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:bash") { return .bashServerTool(try OpenRouter.BashServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:shell") { return .shellServerToolOpenRouter(try OpenRouter.ShellServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:tool_search") { return .toolSearchServerTool(try OpenRouter.ToolSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock") { return .clockTool(try OpenRouter.ClockTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .function(let value): try OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.coder.json(value)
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
                case .advisorServerToolOpenRouter(let value): try OpenRouter.AdvisorServerToolOpenRouter.coder.json(value)
                case .subagentServerToolOpenRouter(let value): try OpenRouter.SubagentServerToolOpenRouter.coder.json(value)
                case .datetimeServerTool(let value): try OpenRouter.DatetimeServerTool.coder.json(value)
                case .filesServerTool(let value): try OpenRouter.FilesServerTool.coder.json(value)
                case .fusionServerToolOpenRouter(let value): try OpenRouter.FusionServerToolOpenRouter.coder.json(value)
                case .imageGenerationServerToolOpenRouter(let value): try OpenRouter.ImageGenerationServerToolOpenRouter.coder.json(value)
                case .searchModelsServerToolOpenRouter(let value): try OpenRouter.SearchModelsServerToolOpenRouter.coder.json(value)
                case .webFetchServerTool(let value): try OpenRouter.WebFetchServerTool.coder.json(value)
                case .webSearchServerToolOpenRouter(let value): try OpenRouter.WebSearchServerToolOpenRouter.coder.json(value)
                case .applyPatchServerToolOpenRouter(let value): try OpenRouter.ApplyPatchServerToolOpenRouter.coder.json(value)
                case .bashServerTool(let value): try OpenRouter.BashServerTool.coder.json(value)
                case .shellServerToolOpenRouter(let value): try OpenRouter.ShellServerToolOpenRouter.coder.json(value)
                case .toolSearchServerTool(let value): try OpenRouter.ToolSearchServerTool.coder.json(value)
                case .mcpServerToolOpenRouter(let value): try OpenRouter.McpServerToolOpenRouter.coder.json(value)
                case .clockTool(let value): try OpenRouter.ClockTool.coder.json(value)
                case .videoReadTool(let value): try OpenRouter.VideoReadTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.TypeValue
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.AllowedCallers]?
        public var async: Bool?
        public var deferLoading: Bool?
        public var outputSchema: JSON?

        public init(
            name: String,
            description: String? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil,
            allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.AllowedCallers]? = nil,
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
            type: OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.TypeValue,
            description: String?,
            parameters: JSON?,
            strict: Bool?,
            allowedCallers: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function.AllowedCallers]?,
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

extension OpenRouterContracts3.Presets.Request.CreateFromResponses.Truncation {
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

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPrograms: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenRouterContracts3.Presets.Request.CreateFromResponses.AccessPrograms.Cyber?

        public init(cyber: OpenRouterContracts3.Presets.Request.CreateFromResponses.AccessPrograms.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum ImageConfig: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileSearchCallResults
        case messageInputImageImageUrl
        case computerCallOutputOutputImageUrl
        case reasoningEncryptedContent
        case outputEncryptedContent
        case codeInterpreterCallOutputs
        case webSearchCallResults
        case webSearchCallActionSources
        case messageOutputTextLogprobs
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum Plugins: Hashable, Sendable, JSON.Coded {
        indirect case autoRouterPlugin(OpenRouter.AutoRouterPlugin)
        indirect case autoBetaRouterPlugin(OpenRouter.AutoBetaRouterPlugin)
        indirect case moderationPlugin(OpenRouter.ModerationPlugin)
        indirect case webSearchPlugin(OpenRouter.WebSearchPlugin)
        indirect case webFetchPlugin(OpenRouter.WebFetchPlugin)
        indirect case fileParserPlugin(OpenRouter.FileParserPlugin)
        indirect case responseHealingPlugin(OpenRouter.ResponseHealingPlugin)
        indirect case contextCompressionPlugin(OpenRouter.ContextCompressionPlugin)
        indirect case paretoRouterPlugin(OpenRouter.ParetoRouterPlugin)
        indirect case fusionPlugin(OpenRouter.FusionPlugin)
        indirect case switchyardRouterPlugin(OpenRouter.SwitchyardRouterPlugin)
        indirect case jevRouterPlugin(OpenRouter.JevRouterPlugin)
        indirect case alignmentPlugin(OpenRouter.AlignmentPlugin)
        indirect case armorPlugin(OpenRouter.ArmorPlugin)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var context: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Context?
        public var effort: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Effort?
        public var experimental: OpenRouter.ExperimentalReasoning?
        public var mode: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Mode?
        public var summary: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Summary?
        public var enabled: Bool?
        public var maxTokens: Int64?

        public init(
            context: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Context? = nil,
            effort: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Effort? = nil,
            experimental: OpenRouter.ExperimentalReasoning? = nil,
            mode: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Mode? = nil,
            summary: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning.Summary? = nil,
            enabled: Bool? = nil,
            maxTokens: Int64? = nil
        ) {
            self.context = context
            self.effort = effort
            self.experimental = experimental
            self.mode = mode
            self.summary = summary
            self.enabled = enabled
            self.maxTokens = maxTokens
        }
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum Route: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fallback
        case sort
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case fast
        case flex
        case priority
        case scale
        case ultrafast
        case other(String)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum Store: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case function(OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools.Function)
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
        indirect case advisorServerToolOpenRouter(OpenRouter.AdvisorServerToolOpenRouter)
        indirect case subagentServerToolOpenRouter(OpenRouter.SubagentServerToolOpenRouter)
        indirect case datetimeServerTool(OpenRouter.DatetimeServerTool)
        indirect case filesServerTool(OpenRouter.FilesServerTool)
        indirect case fusionServerToolOpenRouter(OpenRouter.FusionServerToolOpenRouter)
        indirect case imageGenerationServerToolOpenRouter(OpenRouter.ImageGenerationServerToolOpenRouter)
        indirect case searchModelsServerToolOpenRouter(OpenRouter.SearchModelsServerToolOpenRouter)
        indirect case webFetchServerTool(OpenRouter.WebFetchServerTool)
        indirect case webSearchServerToolOpenRouter(OpenRouter.WebSearchServerToolOpenRouter)
        indirect case applyPatchServerToolOpenRouter(OpenRouter.ApplyPatchServerToolOpenRouter)
        indirect case bashServerTool(OpenRouter.BashServerTool)
        indirect case shellServerToolOpenRouter(OpenRouter.ShellServerToolOpenRouter)
        indirect case toolSearchServerTool(OpenRouter.ToolSearchServerTool)
        indirect case mcpServerToolOpenRouter(OpenRouter.McpServerToolOpenRouter)
        indirect case clockTool(OpenRouter.ClockTool)
        indirect case videoReadTool(OpenRouter.VideoReadTool)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Presets.Request.CreateFromResponses {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}
