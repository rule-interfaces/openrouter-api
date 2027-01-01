public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ headers: OpenRouterContracts3.Responses.Request.CreateHeaders,
                _ request: OpenRouterContracts3.Responses.Request.Create
            ) async throws(OpenRouter.Failure) -> Async.Sequence.Witness<OpenRouter.StreamEvents, OpenRouter.Failure>
            func create(
                _ headers: OpenRouterContracts3.Responses.Request.CreateHeaders,
                _ request: OpenRouterContracts3.Responses.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.OpenResponsesResult
        }
    }
}

extension OpenRouterContracts3.Responses: HTTP.Interface {}

extension OpenRouterContracts3.Responses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/responses"
        HTTP.Header.record(OpenRouterContracts3.Responses.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts3.Responses.Request.Create.self, marking: "stream", as: false)
    }
}

extension OpenRouterContracts3.Responses.CreateStream: HTTP.Streaming {
    public typealias Part = OpenRouter.StreamEvents

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/responses"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(OpenRouterContracts3.Responses.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts3.Responses.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension OpenRouterContracts3.Responses {
    public enum Request {}
}

extension OpenRouterContracts3.Responses.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xOpenRouterMetadata: OpenRouterContracts3.Responses.Request.CreateHeaders.Values.XOpenRouterMetadata?

        public init(xOpenRouterMetadata: OpenRouterContracts3.Responses.Request.CreateHeaders.Values.XOpenRouterMetadata? = nil) {
            self.xOpenRouterMetadata = xOpenRouterMetadata
        }
    }
}

extension OpenRouterContracts3.Responses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Absent(OpenRouterContracts3.Responses.Request.Create.Store.`false`)
        public let store: OpenRouterContracts3.Responses.Request.Create.Store
        public var accessPrograms: OpenRouterContracts3.Responses.Request.Create.AccessPrograms?
        public var background: Bool?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var contextManagement: [OpenRouter.ResponsesContextManagement]?
        public var debug: OpenRouter.ChatDebugOptions?
        public var deferredTools: OpenRouter.DeferredToolsControl?
        public var frequencyPenalty: Double?
        public var imageConfig: [String: OpenRouterContracts3.Responses.Request.Create.ImageConfig]?
        public var include: [OpenRouterContracts3.Responses.Request.Create.Include]?
        public var input: OpenRouter.Inputs?
        public var instructions: String?
        public var maxOutputTokens: Int64?
        public var maxToolCalls: Int64?
        public var metadata: [String: String]?
        public var modalities: [OpenRouterContracts3.Responses.Request.Create.Modalities]?
        public var model: String?
        public var models: [String]?
        public var parallelToolCalls: Bool?
        public var plugins: [OpenRouterContracts3.Responses.Request.Create.Plugins]?
        public var presencePenalty: Double?
        public var previousResponseId: JSON?
        public var prompt: OpenRouter.StoredPromptTemplate?
        public var promptCacheKey: String?
        public var promptCacheOptions: OpenRouter.PromptCacheOptions?
        public var provider: OpenRouter.ProviderPreferences?
        public var reasoning: OpenRouterContracts3.Responses.Request.Create.Reasoning?
        public var route: OpenRouterContracts3.Responses.Request.Create.Route?
        public var safetyIdentifier: String?
        public var serviceTier: OpenRouterContracts3.Responses.Request.Create.ServiceTier?
        public var sessionId: String?
        public var stop: OpenRouterContracts3.Responses.Request.Create.Stop?
        public var stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]?
        public var temperature: Double?
        public var text: OpenRouter.TextExtendedConfig?
        public var toolChoice: OpenRouter.OpenAIResponsesToolChoice?
        public var tools: [OpenRouterContracts3.Responses.Request.Create.Tools]?
        public var topK: Int64?
        public var topLogprobs: Int64?
        public var topP: Double?
        public var trace: OpenRouter.TraceConfig?
        public var truncation: OpenRouterContracts3.Responses.Request.Create.Truncation?
        public var user: String?

        @inline(never)
        public init(
            accessPrograms: OpenRouterContracts3.Responses.Request.Create.AccessPrograms? = nil,
            background: Bool? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            contextManagement: [OpenRouter.ResponsesContextManagement]? = nil,
            debug: OpenRouter.ChatDebugOptions? = nil,
            deferredTools: OpenRouter.DeferredToolsControl? = nil,
            frequencyPenalty: Double? = nil,
            imageConfig: [String: OpenRouterContracts3.Responses.Request.Create.ImageConfig]? = nil,
            include: [OpenRouterContracts3.Responses.Request.Create.Include]? = nil,
            input: OpenRouter.Inputs? = nil,
            instructions: String? = nil,
            maxOutputTokens: Int64? = nil,
            maxToolCalls: Int64? = nil,
            metadata: [String: String]? = nil,
            modalities: [OpenRouterContracts3.Responses.Request.Create.Modalities]? = nil,
            model: String? = nil,
            models: [String]? = nil,
            parallelToolCalls: Bool? = nil,
            plugins: [OpenRouterContracts3.Responses.Request.Create.Plugins]? = nil,
            presencePenalty: Double? = nil,
            previousResponseId: JSON? = nil,
            prompt: OpenRouter.StoredPromptTemplate? = nil,
            promptCacheKey: String? = nil,
            promptCacheOptions: OpenRouter.PromptCacheOptions? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            reasoning: OpenRouterContracts3.Responses.Request.Create.Reasoning? = nil,
            route: OpenRouterContracts3.Responses.Request.Create.Route? = nil,
            safetyIdentifier: String? = nil,
            serviceTier: OpenRouterContracts3.Responses.Request.Create.ServiceTier? = nil,
            sessionId: String? = nil,
            stop: OpenRouterContracts3.Responses.Request.Create.Stop? = nil,
            stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
            temperature: Double? = nil,
            text: OpenRouter.TextExtendedConfig? = nil,
            toolChoice: OpenRouter.OpenAIResponsesToolChoice? = nil,
            tools: [OpenRouterContracts3.Responses.Request.Create.Tools]? = nil,
            topK: Int64? = nil,
            topLogprobs: Int64? = nil,
            topP: Double? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            truncation: OpenRouterContracts3.Responses.Request.Create.Truncation? = nil,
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
            store: OpenRouterContracts3.Responses.Request.Create.Store,
            accessPrograms: OpenRouterContracts3.Responses.Request.Create.AccessPrograms?,
            background: Bool?,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            contextManagement: [OpenRouter.ResponsesContextManagement]?,
            debug: OpenRouter.ChatDebugOptions?,
            deferredTools: OpenRouter.DeferredToolsControl?,
            frequencyPenalty: Double?,
            imageConfig: [String: OpenRouterContracts3.Responses.Request.Create.ImageConfig]?,
            include: [OpenRouterContracts3.Responses.Request.Create.Include]?,
            input: OpenRouter.Inputs?,
            instructions: String?,
            maxOutputTokens: Int64?,
            maxToolCalls: Int64?,
            metadata: [String: String]?,
            modalities: [OpenRouterContracts3.Responses.Request.Create.Modalities]?,
            model: String?,
            models: [String]?,
            parallelToolCalls: Bool?,
            plugins: [OpenRouterContracts3.Responses.Request.Create.Plugins]?,
            presencePenalty: Double?,
            previousResponseId: JSON?,
            prompt: OpenRouter.StoredPromptTemplate?,
            promptCacheKey: String?,
            promptCacheOptions: OpenRouter.PromptCacheOptions?,
            provider: OpenRouter.ProviderPreferences?,
            reasoning: OpenRouterContracts3.Responses.Request.Create.Reasoning?,
            route: OpenRouterContracts3.Responses.Request.Create.Route?,
            safetyIdentifier: String?,
            serviceTier: OpenRouterContracts3.Responses.Request.Create.ServiceTier?,
            sessionId: String?,
            stop: OpenRouterContracts3.Responses.Request.Create.Stop?,
            stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]?,
            temperature: Double?,
            text: OpenRouter.TextExtendedConfig?,
            toolChoice: OpenRouter.OpenAIResponsesToolChoice?,
            tools: [OpenRouterContracts3.Responses.Request.Create.Tools]?,
            topK: Int64?,
            topLogprobs: Int64?,
            topP: Double?,
            trace: OpenRouter.TraceConfig?,
            truncation: OpenRouterContracts3.Responses.Request.Create.Truncation?,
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

extension OpenRouterContracts3.Responses.Request.CreateHeaders.Values.XOpenRouterMetadata {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Responses.Request.CreateHeaders.Values {
    public enum XOpenRouterMetadata: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension OpenRouterContracts3.Responses.Request.CreateHeaders {
    public static var names: [String] { ["X-OpenRouter-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xOpenRouterMetadata: values.xOpenRouterMetadata)
    }

    public var values: Values { .init(xOpenRouterMetadata: xOpenRouterMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts3.Responses.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-OpenRouter-Metadata")
        public var xOpenRouterMetadata: OpenRouterContracts3.Responses.Request.CreateHeaders.Values.XOpenRouterMetadata?

        public init(xOpenRouterMetadata: OpenRouterContracts3.Responses.Request.CreateHeaders.Values.XOpenRouterMetadata? = nil) {
            self.xOpenRouterMetadata = xOpenRouterMetadata
        }
    }
}

extension OpenRouterContracts3.Responses.Request.Create.AccessPrograms.Cyber {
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

extension OpenRouterContracts3.Responses.Request.Create.AccessPrograms {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case daybreakBlue
        case daybreakRed
        case other(String)
    }
}

extension OpenRouterContracts3.Responses.Request.Create.ImageConfig {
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

extension OpenRouterContracts3.Responses.Request.Create.Include {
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

extension OpenRouterContracts3.Responses.Request.Create.Modalities {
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

extension OpenRouterContracts3.Responses.Request.Create.Plugins {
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

extension OpenRouterContracts3.Responses.Request.Create.Reasoning.Context {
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

extension OpenRouterContracts3.Responses.Request.Create.Reasoning.Effort {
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

extension OpenRouterContracts3.Responses.Request.Create.Reasoning.Mode {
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

extension OpenRouterContracts3.Responses.Request.Create.Reasoning.Summary {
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

extension OpenRouterContracts3.Responses.Request.Create.Reasoning {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case allTurns
        case currentTurn
        case other(String)
    }
}

extension OpenRouterContracts3.Responses.Request.Create.Reasoning {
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

extension OpenRouterContracts3.Responses.Request.Create.Reasoning {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case pro
        case other(String)
    }
}

extension OpenRouterContracts3.Responses.Request.Create.Reasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}

extension OpenRouterContracts3.Responses.Request.Create.Route {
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

extension OpenRouterContracts3.Responses.Request.Create.ServiceTier {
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

extension OpenRouterContracts3.Responses.Request.Create.Stop {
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

extension OpenRouterContracts3.Responses.Request.Create.Store {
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

extension OpenRouterContracts3.Responses.Request.Create.Tools.Function.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Responses.Request.Create.Tools.Function.AllowedCallers {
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

extension OpenRouterContracts3.Responses.Request.Create.Tools.Function {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenRouterContracts3.Responses.Request.Create.Tools.Function {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}

extension OpenRouterContracts3.Responses.Request.Create.Tools {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["execution"] == .string("client") && json["type"] == .string("video_read") { return .videoReadTool(try OpenRouter.VideoReadTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_use_preview") { return .computerUseServerTool(try OpenRouter.ComputerUseServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("namespace") { return .namespaceTool(try OpenRouter.NamespaceTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .function(try OpenRouterContracts3.Responses.Request.Create.Tools.Function.coder.parse(json: json)) }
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
                case .function(let value): try OpenRouterContracts3.Responses.Request.Create.Tools.Function.coder.json(value)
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

extension OpenRouterContracts3.Responses.Request.Create.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouterContracts3.Responses.Request.Create.Tools.Function.TypeValue
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var allowedCallers: [OpenRouterContracts3.Responses.Request.Create.Tools.Function.AllowedCallers]?
        public var async: Bool?
        public var deferLoading: Bool?
        public var outputSchema: JSON?

        public init(
            name: String,
            description: String? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil,
            allowedCallers: [OpenRouterContracts3.Responses.Request.Create.Tools.Function.AllowedCallers]? = nil,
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
            type: OpenRouterContracts3.Responses.Request.Create.Tools.Function.TypeValue,
            description: String?,
            parameters: JSON?,
            strict: Bool?,
            allowedCallers: [OpenRouterContracts3.Responses.Request.Create.Tools.Function.AllowedCallers]?,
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

extension OpenRouterContracts3.Responses.Request.Create.Truncation {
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

extension OpenRouterContracts3.Responses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPrograms: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenRouterContracts3.Responses.Request.Create.AccessPrograms.Cyber?

        public init(cyber: OpenRouterContracts3.Responses.Request.Create.AccessPrograms.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenRouterContracts3.Responses.Request.Create {
    public enum ImageConfig: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouterContracts3.Responses.Request.Create {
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

extension OpenRouterContracts3.Responses.Request.Create {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension OpenRouterContracts3.Responses.Request.Create {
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

extension OpenRouterContracts3.Responses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var context: OpenRouterContracts3.Responses.Request.Create.Reasoning.Context?
        public var effort: OpenRouterContracts3.Responses.Request.Create.Reasoning.Effort?
        public var experimental: OpenRouter.ExperimentalReasoning?
        public var mode: OpenRouterContracts3.Responses.Request.Create.Reasoning.Mode?
        public var summary: OpenRouterContracts3.Responses.Request.Create.Reasoning.Summary?
        public var enabled: Bool?
        public var maxTokens: Int64?

        public init(
            context: OpenRouterContracts3.Responses.Request.Create.Reasoning.Context? = nil,
            effort: OpenRouterContracts3.Responses.Request.Create.Reasoning.Effort? = nil,
            experimental: OpenRouter.ExperimentalReasoning? = nil,
            mode: OpenRouterContracts3.Responses.Request.Create.Reasoning.Mode? = nil,
            summary: OpenRouterContracts3.Responses.Request.Create.Reasoning.Summary? = nil,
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

extension OpenRouterContracts3.Responses.Request.Create {
    public enum Route: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fallback
        case sort
        case other(String)
    }
}

extension OpenRouterContracts3.Responses.Request.Create {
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

extension OpenRouterContracts3.Responses.Request.Create {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension OpenRouterContracts3.Responses.Request.Create {
    public enum Store: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension OpenRouterContracts3.Responses.Request.Create {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case function(OpenRouterContracts3.Responses.Request.Create.Tools.Function)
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

extension OpenRouterContracts3.Responses.Request.Create {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}
