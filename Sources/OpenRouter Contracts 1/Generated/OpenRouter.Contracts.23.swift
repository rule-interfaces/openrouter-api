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

extension OpenRouterContracts1.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ headers: OpenRouterContracts1.Chat.Completions.Request.CreateHeaders,
                _ request: OpenRouterContracts1.Chat.Completions.Request.Create
            ) async throws(OpenRouter.Failure) -> Async.Sequence.Witness<OpenRouter.ChatStreamChunk, OpenRouter.Failure>
            func create(
                _ headers: OpenRouterContracts1.Chat.Completions.Request.CreateHeaders,
                _ request: OpenRouterContracts1.Chat.Completions.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.ChatResult
        }
    }
}

extension OpenRouterContracts1.Chat.Completions: HTTP.Interface {}

extension OpenRouterContracts1.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/chat/completions"
        HTTP.Header.record(OpenRouterContracts1.Chat.Completions.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts1.Chat.Completions.Request.Create.self, marking: "stream", as: false)
    }
}

extension OpenRouterContracts1.Chat.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = OpenRouter.ChatStreamChunk

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/chat/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(OpenRouterContracts1.Chat.Completions.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts1.Chat.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension OpenRouterContracts1.Chat.Completions {
    public enum Request {}
}

extension OpenRouterContracts1.Chat.Completions.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xOpenRouterMetadata: OpenRouterContracts1.Chat.Completions.Request.CreateHeaders.Values.XOpenRouterMetadata?

        public init(xOpenRouterMetadata: OpenRouterContracts1.Chat.Completions.Request.CreateHeaders.Values.XOpenRouterMetadata? = nil) {
            self.xOpenRouterMetadata = xOpenRouterMetadata
        }
    }
}

extension OpenRouterContracts1.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [OpenRouter.ChatMessages]
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var debug: OpenRouter.ChatDebugOptions?
        public var deferredTools: OpenRouter.DeferredToolsControl?
        public var frequencyPenalty: Double?
        public var imageConfig: [String: OpenRouterContracts1.Chat.Completions.Request.Create.ImageConfig]?
        public var logitBias: [String: Double]?
        public var logprobs: Bool?
        public var maxCompletionTokens: Int64?
        public var maxTokens: Int64?
        public var metadata: [String: String]?
        public var minP: Double?
        public var modalities: [OpenRouterContracts1.Chat.Completions.Request.Create.Modalities]?
        public var model: String?
        public var models: [String]?
        public var parallelToolCalls: Bool?
        public var plugins: [OpenRouterContracts1.Chat.Completions.Request.Create.Plugins]?
        public var prediction: OpenRouter.Prediction?
        public var presencePenalty: Double?
        public var promptCacheKey: String?
        public var promptCacheOptions: OpenRouter.PromptCacheOptions?
        public var provider: OpenRouter.ProviderPreferences?
        public var reasoning: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning?
        public var reasoningEffort: OpenRouterContracts1.Chat.Completions.Request.Create.ReasoningEffort?
        public var repetitionPenalty: Double?
        public var responseFormat: OpenRouterContracts1.Chat.Completions.Request.Create.ResponseFormat?
        public var route: OpenRouterContracts1.Chat.Completions.Request.Create.Route?
        public var seed: Int64?
        public var serviceTier: OpenRouterContracts1.Chat.Completions.Request.Create.ServiceTier?
        public var sessionId: String?
        public var stop: OpenRouterContracts1.Chat.Completions.Request.Create.Stop?
        public var stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]?
        public var streamOptions: OpenRouter.ChatStreamOptions?
        public var temperature: Double?
        public var toolChoice: OpenRouter.ChatToolChoice?
        public var tools: [OpenRouter.ChatFunctionTool]?
        public var topA: Double?
        public var topK: Int64?
        public var topLogprobs: Int64?
        public var topP: Double?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            messages: [OpenRouter.ChatMessages],
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            debug: OpenRouter.ChatDebugOptions? = nil,
            deferredTools: OpenRouter.DeferredToolsControl? = nil,
            frequencyPenalty: Double? = nil,
            imageConfig: [String: OpenRouterContracts1.Chat.Completions.Request.Create.ImageConfig]? = nil,
            logitBias: [String: Double]? = nil,
            logprobs: Bool? = nil,
            maxCompletionTokens: Int64? = nil,
            maxTokens: Int64? = nil,
            metadata: [String: String]? = nil,
            minP: Double? = nil,
            modalities: [OpenRouterContracts1.Chat.Completions.Request.Create.Modalities]? = nil,
            model: String? = nil,
            models: [String]? = nil,
            parallelToolCalls: Bool? = nil,
            plugins: [OpenRouterContracts1.Chat.Completions.Request.Create.Plugins]? = nil,
            prediction: OpenRouter.Prediction? = nil,
            presencePenalty: Double? = nil,
            promptCacheKey: String? = nil,
            promptCacheOptions: OpenRouter.PromptCacheOptions? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            reasoning: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning? = nil,
            reasoningEffort: OpenRouterContracts1.Chat.Completions.Request.Create.ReasoningEffort? = nil,
            repetitionPenalty: Double? = nil,
            responseFormat: OpenRouterContracts1.Chat.Completions.Request.Create.ResponseFormat? = nil,
            route: OpenRouterContracts1.Chat.Completions.Request.Create.Route? = nil,
            seed: Int64? = nil,
            serviceTier: OpenRouterContracts1.Chat.Completions.Request.Create.ServiceTier? = nil,
            sessionId: String? = nil,
            stop: OpenRouterContracts1.Chat.Completions.Request.Create.Stop? = nil,
            stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
            streamOptions: OpenRouter.ChatStreamOptions? = nil,
            temperature: Double? = nil,
            toolChoice: OpenRouter.ChatToolChoice? = nil,
            tools: [OpenRouter.ChatFunctionTool]? = nil,
            topA: Double? = nil,
            topK: Int64? = nil,
            topLogprobs: Int64? = nil,
            topP: Double? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.messages = messages
            self.cacheControl = cacheControl
            self.debug = debug
            self.deferredTools = deferredTools
            self.frequencyPenalty = frequencyPenalty
            self.imageConfig = imageConfig
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.maxCompletionTokens = maxCompletionTokens
            self.maxTokens = maxTokens
            self.metadata = metadata
            self.minP = minP
            self.modalities = modalities
            self.model = model
            self.models = models
            self.parallelToolCalls = parallelToolCalls
            self.plugins = plugins
            self.prediction = prediction
            self.presencePenalty = presencePenalty
            self.promptCacheKey = promptCacheKey
            self.promptCacheOptions = promptCacheOptions
            self.provider = provider
            self.reasoning = reasoning
            self.reasoningEffort = reasoningEffort
            self.repetitionPenalty = repetitionPenalty
            self.responseFormat = responseFormat
            self.route = route
            self.seed = seed
            self.serviceTier = serviceTier
            self.sessionId = sessionId
            self.stop = stop
            self.stopServerToolsWhen = stopServerToolsWhen
            self.streamOptions = streamOptions
            self.temperature = temperature
            self.toolChoice = toolChoice
            self.tools = tools
            self.topA = topA
            self.topK = topK
            self.topLogprobs = topLogprobs
            self.topP = topP
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.CreateHeaders.Values.XOpenRouterMetadata {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Chat.Completions.Request.CreateHeaders.Values {
    public enum XOpenRouterMetadata: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.CreateHeaders {
    public static var names: [String] { ["X-OpenRouter-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xOpenRouterMetadata: values.xOpenRouterMetadata)
    }

    public var values: Values { .init(xOpenRouterMetadata: xOpenRouterMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts1.Chat.Completions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-OpenRouter-Metadata")
        public var xOpenRouterMetadata: OpenRouterContracts1.Chat.Completions.Request.CreateHeaders.Values.XOpenRouterMetadata?

        public init(xOpenRouterMetadata: OpenRouterContracts1.Chat.Completions.Request.CreateHeaders.Values.XOpenRouterMetadata? = nil) {
            self.xOpenRouterMetadata = xOpenRouterMetadata
        }
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create.ImageConfig {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.Modalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create.Plugins {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Context {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Effort {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Mode {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Summary {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case allTurns
        case currentTurn
        case other(String)
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case pro
        case other(String)
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create.ReasoningEffort {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.ResponseFormat {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .chatFormatJsonSchemaConfig(try OpenRouter.ChatFormatJsonSchemaConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("grammar") { return .chatFormatGrammarConfig(try OpenRouter.ChatFormatGrammarConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .chatFormatTextConfig(try OpenRouter.ChatFormatTextConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json_object") { return .chatFormatJsonObjectConfig(try OpenRouter.ChatFormatJsonObjectConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("python") { return .chatFormatPythonConfig(try OpenRouter.ChatFormatPythonConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatFormatTextConfig(let value): try OpenRouter.ChatFormatTextConfig.coder.json(value)
                case .chatFormatJsonObjectConfig(let value): try OpenRouter.ChatFormatJsonObjectConfig.coder.json(value)
                case .chatFormatJsonSchemaConfig(let value): try OpenRouter.ChatFormatJsonSchemaConfig.coder.json(value)
                case .chatFormatGrammarConfig(let value): try OpenRouter.ChatFormatGrammarConfig.coder.json(value)
                case .chatFormatPythonConfig(let value): try OpenRouter.ChatFormatPythonConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create.Route {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.ServiceTier {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create.Stop {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create {
    public enum ImageConfig: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case audio
        case other(String)
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var context: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Context?
        public var effort: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Effort?
        public var enabled: Bool?
        public var exclude: Bool?
        public var maxTokens: Int64?
        public var mode: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Mode?
        public var summary: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Summary?

        public init(
            context: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Context? = nil,
            effort: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Effort? = nil,
            enabled: Bool? = nil,
            exclude: Bool? = nil,
            maxTokens: Int64? = nil,
            mode: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Mode? = nil,
            summary: OpenRouterContracts1.Chat.Completions.Request.Create.Reasoning.Summary? = nil
        ) {
            self.context = context
            self.effort = effort
            self.enabled = enabled
            self.exclude = exclude
            self.maxTokens = maxTokens
            self.mode = mode
            self.summary = summary
        }
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded {
        indirect case chatFormatTextConfig(OpenRouter.ChatFormatTextConfig)
        indirect case chatFormatJsonObjectConfig(OpenRouter.ChatFormatJsonObjectConfig)
        indirect case chatFormatJsonSchemaConfig(OpenRouter.ChatFormatJsonSchemaConfig)
        indirect case chatFormatGrammarConfig(OpenRouter.ChatFormatGrammarConfig)
        indirect case chatFormatPythonConfig(OpenRouter.ChatFormatPythonConfig)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create {
    public enum Route: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fallback
        case sort
        case other(String)
    }
}

extension OpenRouterContracts1.Chat.Completions.Request.Create {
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

extension OpenRouterContracts1.Chat.Completions.Request.Create {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
