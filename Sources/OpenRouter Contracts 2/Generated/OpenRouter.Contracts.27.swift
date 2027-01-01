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

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ headers: OpenRouterContracts2.Messages.Request.CreateHeaders,
                _ request: OpenRouterContracts2.Messages.Request.Create
            ) async throws(OpenRouter.Failure) -> Async.Sequence.Witness<OpenRouter.MessagesStreamingResponse, OpenRouter.Failure>
            func create(
                _ headers: OpenRouterContracts2.Messages.Request.CreateHeaders,
                _ request: OpenRouterContracts2.Messages.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.MessagesResult
        }
    }
}

extension OpenRouterContracts2.Messages: HTTP.Interface {}

extension OpenRouterContracts2.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/messages"
        HTTP.Header.record(OpenRouterContracts2.Messages.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts2.Messages.Request.Create.self, marking: "stream", as: false)
    }
}

extension OpenRouterContracts2.Messages.CreateStream: HTTP.Streaming {
    public typealias Part = OpenRouter.MessagesStreamingResponse

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/messages"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(OpenRouterContracts2.Messages.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts2.Messages.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.named, end: .part("event", ["message_stop"])) }
}

extension OpenRouterContracts2.Messages {
    public enum Request {}
}

extension OpenRouterContracts2.Messages.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xOpenRouterMetadata: OpenRouterContracts2.Messages.Request.CreateHeaders.Values.XOpenRouterMetadata?

        public init(xOpenRouterMetadata: OpenRouterContracts2.Messages.Request.CreateHeaders.Values.XOpenRouterMetadata? = nil) {
            self.xOpenRouterMetadata = xOpenRouterMetadata
        }
    }
}

extension OpenRouterContracts2.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var compaction: OpenRouter.AnthropicOnDemandCompaction?
        public var contextManagement: OpenRouterContracts2.Messages.Request.Create.ContextManagement?
        public var deferredTools: OpenRouter.DeferredToolsControl?
        public var fallbacks: [OpenRouter.MessagesFallbackParam]?
        public var maxTokens: Int64?
        public var mcpServers: [OpenRouter.MessagesMcpServer]?
        public var messages: [OpenRouter.MessagesMessageParam]?
        public var metadata: OpenRouterContracts2.Messages.Request.Create.Metadata?
        public var models: [String]?
        public var outputConfig: OpenRouter.MessagesOutputConfig?
        public var plugins: [OpenRouterContracts2.Messages.Request.Create.Plugins]?
        public var provider: OpenRouter.ProviderPreferences?
        public var route: OpenRouterContracts2.Messages.Request.Create.Route?
        public var safeguards: [OpenRouter.AnthropicSafeguard]?
        public var serviceTier: String?
        public var sessionId: String?
        public var speed: OpenRouterContracts2.Messages.Request.Create.Speed?
        public var stopSequences: [String]?
        public var stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]?
        public var system: OpenRouterContracts2.Messages.Request.Create.System?
        public var temperature: Double?
        public var thinking: OpenRouterContracts2.Messages.Request.Create.Thinking?
        public var toolChoice: OpenRouterContracts2.Messages.Request.Create.ToolChoice?
        public var tools: [OpenRouterContracts2.Messages.Request.Create.Tools]?
        public var topK: Int64?
        public var topP: Double?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            model: String,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            compaction: OpenRouter.AnthropicOnDemandCompaction? = nil,
            contextManagement: OpenRouterContracts2.Messages.Request.Create.ContextManagement? = nil,
            deferredTools: OpenRouter.DeferredToolsControl? = nil,
            fallbacks: [OpenRouter.MessagesFallbackParam]? = nil,
            maxTokens: Int64? = nil,
            mcpServers: [OpenRouter.MessagesMcpServer]? = nil,
            messages: [OpenRouter.MessagesMessageParam]? = nil,
            metadata: OpenRouterContracts2.Messages.Request.Create.Metadata? = nil,
            models: [String]? = nil,
            outputConfig: OpenRouter.MessagesOutputConfig? = nil,
            plugins: [OpenRouterContracts2.Messages.Request.Create.Plugins]? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            route: OpenRouterContracts2.Messages.Request.Create.Route? = nil,
            safeguards: [OpenRouter.AnthropicSafeguard]? = nil,
            serviceTier: String? = nil,
            sessionId: String? = nil,
            speed: OpenRouterContracts2.Messages.Request.Create.Speed? = nil,
            stopSequences: [String]? = nil,
            stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
            system: OpenRouterContracts2.Messages.Request.Create.System? = nil,
            temperature: Double? = nil,
            thinking: OpenRouterContracts2.Messages.Request.Create.Thinking? = nil,
            toolChoice: OpenRouterContracts2.Messages.Request.Create.ToolChoice? = nil,
            tools: [OpenRouterContracts2.Messages.Request.Create.Tools]? = nil,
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

extension OpenRouterContracts2.Messages.Request.CreateHeaders.Values.XOpenRouterMetadata {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.CreateHeaders.Values {
    public enum XOpenRouterMetadata: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case enabled
    }
}

extension OpenRouterContracts2.Messages.Request.CreateHeaders {
    public static var names: [String] { ["X-OpenRouter-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xOpenRouterMetadata: values.xOpenRouterMetadata)
    }

    public var values: Values { .init(xOpenRouterMetadata: xOpenRouterMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts2.Messages.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-OpenRouter-Metadata")
        public var xOpenRouterMetadata: OpenRouterContracts2.Messages.Request.CreateHeaders.Values.XOpenRouterMetadata?

        public init(xOpenRouterMetadata: OpenRouterContracts2.Messages.Request.CreateHeaders.Values.XOpenRouterMetadata? = nil) {
            self.xOpenRouterMetadata = xOpenRouterMetadata
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.ClearToolInputs {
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

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.Trigger {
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

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919 {
    public enum ClearToolInputs: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case list([String])
        case other(JSON)
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919 {
    public enum Trigger: Hashable, Sendable, JSON.Coded {
        indirect case anthropicInputTokensTrigger(OpenRouter.AnthropicInputTokensTrigger)
        indirect case anthropicToolUsesTrigger(OpenRouter.AnthropicToolUsesTrigger)
        case other(JSON)
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clearToolUses20250919 = "clear_tool_uses_20250919"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep.All.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep.All {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("thinking_turns") { return .anthropicThinkingTurns(try OpenRouter.AnthropicThinkingTurns.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("all") {
                    return .all(try OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep.All.coder.parse(json: json))
                }
                if json.isString && [.string("all")].contains(json) { return .all2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicThinkingTurns(let value): try OpenRouter.AnthropicThinkingTurns.coder.json(value)
                case .all(let value): try OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep.All.coder.json(value)
                case .all2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep.All.TypeValue

        public init() {
            self.type = .all
        }

        private init(type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep.All.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015 {
    public enum Keep: Hashable, Sendable, JSON.Coded {
        indirect case anthropicThinkingTurns(OpenRouter.AnthropicThinkingTurns)
        indirect case all(OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep.All)
        indirect case all2(String)
        case other(JSON)
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clearThinking20251015 = "clear_thinking_20251015"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.Trigger.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.Trigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputTokens = "input_tokens"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.Trigger.TypeValue
        public var value: Int64

        public init(value: Int64) {
            self.value = value
            self.type = .inputTokens
        }

        private init(type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.Trigger.TypeValue, value: Int64) {
            self.type = type
            self.value = value
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compact20260112 = "compact_20260112"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("clear_tool_uses_20250919") {
                    return .clearToolUses20250919(try OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("clear_thinking_20251015") {
                    return .clearThinking20251015(try OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("compact_20260112") {
                    return .compact20260112(try OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clearToolUses20250919(let value): try OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.coder.json(value)
                case .clearThinking20251015(let value): try OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.coder.json(value)
                case .compact20260112(let value): try OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearToolUses20250919: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.TypeValue
        public var clearAtLeast: OpenRouter.AnthropicInputTokensClearAtLeast?
        public var clearToolInputs: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.ClearToolInputs?
        public var excludeTools: [String]?
        public var keep: OpenRouter.AnthropicToolUsesKeep?
        public var trigger: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.Trigger?

        public init(
            clearAtLeast: OpenRouter.AnthropicInputTokensClearAtLeast? = nil,
            clearToolInputs: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.ClearToolInputs? = nil,
            excludeTools: [String]? = nil,
            keep: OpenRouter.AnthropicToolUsesKeep? = nil,
            trigger: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.Trigger? = nil
        ) {
            self.clearAtLeast = clearAtLeast
            self.clearToolInputs = clearToolInputs
            self.excludeTools = excludeTools
            self.keep = keep
            self.trigger = trigger
            self.type = .clearToolUses20250919
        }

        private init(
            type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.TypeValue,
            clearAtLeast: OpenRouter.AnthropicInputTokensClearAtLeast?,
            clearToolInputs: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.ClearToolInputs?,
            excludeTools: [String]?,
            keep: OpenRouter.AnthropicToolUsesKeep?,
            trigger: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919.Trigger?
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

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearThinking20251015: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.TypeValue
        public var keep: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep?

        public init(keep: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep? = nil) {
            self.keep = keep
            self.type = .clearThinking20251015
        }

        private init(
            type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.TypeValue,
            keep: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015.Keep?
        ) {
            self.type = type
            self.keep = keep
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compact20260112: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.TypeValue
        public var instructions: String?
        public var pauseAfterCompaction: Bool?
        public var trigger: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.Trigger?

        public init(instructions: String? = nil, pauseAfterCompaction: Bool? = nil, trigger: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.Trigger? = nil) {
            self.instructions = instructions
            self.pauseAfterCompaction = pauseAfterCompaction
            self.trigger = trigger
            self.type = .compact20260112
        }

        private init(
            type: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.TypeValue,
            instructions: String?,
            pauseAfterCompaction: Bool?,
            trigger: OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112.Trigger?
        ) {
            self.type = type
            self.instructions = instructions
            self.pauseAfterCompaction = pauseAfterCompaction
            self.trigger = trigger
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ContextManagement {
    public enum Edits: Hashable, Sendable, JSON.Coded {
        indirect case clearToolUses20250919(OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearToolUses20250919)
        indirect case clearThinking20251015(OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.ClearThinking20251015)
        indirect case compact20260112(OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits.Compact20260112)
        case other(JSON)
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Plugins {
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

extension OpenRouterContracts2.Messages.Request.Create.Route {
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

extension OpenRouterContracts2.Messages.Request.Create.Speed {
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

extension OpenRouterContracts2.Messages.Request.Create.System {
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

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.Display {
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

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled {
    public enum Display: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case summarized
        case omitted
        case updates
        case titles
        case other(String)
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Disabled.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Disabled {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.Display {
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

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive {
    public enum Display: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case summarized
        case omitted
        case updates
        case titles
        case other(String)
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adaptive
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.BetweenTools.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking.BetweenTools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case betweenTools = "between_tools"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("enabled") { return .enabled(try OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("disabled") { return .disabled(try OpenRouterContracts2.Messages.Request.Create.Thinking.Disabled.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("adaptive") { return .adaptive(try OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("between_tools") { return .betweenTools(try OpenRouterContracts2.Messages.Request.Create.Thinking.BetweenTools.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .enabled(let value): try OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.coder.json(value)
                case .disabled(let value): try OpenRouterContracts2.Messages.Request.Create.Thinking.Disabled.coder.json(value)
                case .adaptive(let value): try OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.coder.json(value)
                case .betweenTools(let value): try OpenRouterContracts2.Messages.Request.Create.Thinking.BetweenTools.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enabled: Hashable, Sendable, JSON.Coded {
        public var budgetTokens: Int64
        public let type: OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.TypeValue
        public var blockBinding: OpenRouter.AnthropicThinkingBlockBinding?
        public var display: OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.Display?

        public init(budgetTokens: Int64, blockBinding: OpenRouter.AnthropicThinkingBlockBinding? = nil, display: OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.Display? = nil) {
            self.budgetTokens = budgetTokens
            self.blockBinding = blockBinding
            self.display = display
            self.type = .enabled
        }

        private init(
            budgetTokens: Int64,
            type: OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.TypeValue,
            blockBinding: OpenRouter.AnthropicThinkingBlockBinding?,
            display: OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled.Display?
        ) {
            self.budgetTokens = budgetTokens
            self.type = type
            self.blockBinding = blockBinding
            self.display = display
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disabled: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.Thinking.Disabled.TypeValue

        public init() {
            self.type = .disabled
        }

        private init(type: OpenRouterContracts2.Messages.Request.Create.Thinking.Disabled.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Adaptive: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.TypeValue
        public var blockBinding: OpenRouter.AnthropicThinkingBlockBinding?
        public var display: OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.Display?

        public init(blockBinding: OpenRouter.AnthropicThinkingBlockBinding? = nil, display: OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.Display? = nil) {
            self.blockBinding = blockBinding
            self.display = display
            self.type = .adaptive
        }

        private init(
            type: OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.TypeValue,
            blockBinding: OpenRouter.AnthropicThinkingBlockBinding?,
            display: OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive.Display?
        ) {
            self.type = type
            self.blockBinding = blockBinding
            self.display = display
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Thinking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetweenTools: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.Thinking.BetweenTools.TypeValue

        public init() {
            self.type = .betweenTools
        }

        private init(type: OpenRouterContracts2.Messages.Request.Create.Thinking.BetweenTools.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice.Auto.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice.Auto {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice.`Any`.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice.`Any` {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case any
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice.None.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice.None {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice.Tool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice.Tool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tool") { return .tool(try OpenRouterContracts2.Messages.Request.Create.ToolChoice.Tool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auto") { return .auto(try OpenRouterContracts2.Messages.Request.Create.ToolChoice.Auto.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("any") { return .any(try OpenRouterContracts2.Messages.Request.Create.ToolChoice.`Any`.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("none") { return .none(try OpenRouterContracts2.Messages.Request.Create.ToolChoice.None.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try OpenRouterContracts2.Messages.Request.Create.ToolChoice.Auto.coder.json(value)
                case .any(let value): try OpenRouterContracts2.Messages.Request.Create.ToolChoice.`Any`.coder.json(value)
                case .none(let value): try OpenRouterContracts2.Messages.Request.Create.ToolChoice.None.coder.json(value)
                case .tool(let value): try OpenRouterContracts2.Messages.Request.Create.ToolChoice.Tool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auto: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.ToolChoice.Auto.TypeValue
        public var disableParallelToolUse: Bool?

        public init(disableParallelToolUse: Bool? = nil) {
            self.disableParallelToolUse = disableParallelToolUse
            self.type = .auto
        }

        private init(type: OpenRouterContracts2.Messages.Request.Create.ToolChoice.Auto.TypeValue, disableParallelToolUse: Bool?) {
            self.type = type
            self.disableParallelToolUse = disableParallelToolUse
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct `Any`: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.ToolChoice.`Any`.TypeValue
        public var disableParallelToolUse: Bool?

        public init(disableParallelToolUse: Bool? = nil) {
            self.disableParallelToolUse = disableParallelToolUse
            self.type = .any
        }

        private init(type: OpenRouterContracts2.Messages.Request.Create.ToolChoice.`Any`.TypeValue, disableParallelToolUse: Bool?) {
            self.type = type
            self.disableParallelToolUse = disableParallelToolUse
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct None: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouterContracts2.Messages.Request.Create.ToolChoice.None.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenRouterContracts2.Messages.Request.Create.ToolChoice.None.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.ToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouterContracts2.Messages.Request.Create.ToolChoice.Tool.TypeValue
        public var disableParallelToolUse: Bool?

        public init(name: String, disableParallelToolUse: Bool? = nil) {
            self.name = name
            self.disableParallelToolUse = disableParallelToolUse
            self.type = .tool
        }

        private init(name: String, type: OpenRouterContracts2.Messages.Request.Create.ToolChoice.Tool.TypeValue, disableParallelToolUse: Bool?) {
            self.name = name
            self.type = type
            self.disableParallelToolUse = disableParallelToolUse
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Custom {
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

extension OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bash
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bash20250124 = "bash_20250124"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strReplaceEditor = "str_replace_editor"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textEditor20250124 = "text_editor_20250124"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch20250305 = "web_search_20250305"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.AllowedCallers {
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

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209 {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case codeExecution20250825
        case codeExecution20260120
        case other(String)
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch20260209 = "web_search_20260209"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.AllowedCallers {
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

extension OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.Name {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301 {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case codeExecution20250825
        case codeExecution20260120
        case other(String)
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advisor
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advisor20260301 = "advisor_20260301"
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["name"] == .string("advisor") && json["type"] == .string("advisor_20260301") {
                    return .advisor20260301(try OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("bash") && json["type"] == .string("bash_20250124") {
                    return .bash20250124(try OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("str_replace_editor") && json["type"] == .string("text_editor_20250124") {
                    return .textEditor20250124(try OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("web_search") && json["type"] == .string("web_search_20250305") {
                    return .webSearch20250305(try OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("web_search") && json["type"] == .string("web_search_20260209") {
                    return .webSearch20260209(try OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.coder.parse(json: json))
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
                if json.isObject && OpenRouter.has(json, ["name", "input_schema"]) { return .custom(try OpenRouterContracts2.Messages.Request.Create.Tools.Custom.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type"]) { return .object(try OpenRouterContracts2.Messages.Request.Create.Tools.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .custom(let value): try OpenRouterContracts2.Messages.Request.Create.Tools.Custom.coder.json(value)
                case .bash20250124(let value): try OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124.coder.json(value)
                case .textEditor20250124(let value): try OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124.coder.json(value)
                case .webSearch20250305(let value): try OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305.coder.json(value)
                case .webSearch20260209(let value): try OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.coder.json(value)
                case .advisor20260301(let value): try OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.coder.json(value)
                case .bashServerTool(let value): try OpenRouter.BashServerTool.coder.json(value)
                case .datetimeServerTool(let value): try OpenRouter.DatetimeServerTool.coder.json(value)
                case .imageGenerationServerToolOpenRouter(let value): try OpenRouter.ImageGenerationServerToolOpenRouter.coder.json(value)
                case .messagesSearchModelsServerTool(let value): try OpenRouter.MessagesSearchModelsServerTool.coder.json(value)
                case .webFetchServerTool(let value): try OpenRouter.WebFetchServerTool.coder.json(value)
                case .openRouterWebSearchServerTool(let value): try OpenRouter.OpenRouterWebSearchServerTool.coder.json(value)
                case .object(let value): try OpenRouterContracts2.Messages.Request.Create.Tools.Object.coder.json(value)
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

extension OpenRouterContracts2.Messages.Request.Create.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var inputSchema: OpenRouterContracts2.Messages.Request.Create.Tools.Custom.InputSchema
        public var name: String
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var deferLoading: Bool?
        public var description: String?
        public var strict: Bool?
        public var type: String?

        public init(
            inputSchema: OpenRouterContracts2.Messages.Request.Create.Tools.Custom.InputSchema,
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

extension OpenRouterContracts2.Messages.Request.Create.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bash20250124: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124.Name
        public let type: OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.cacheControl = cacheControl
            self.name = .bash
            self.type = .bash20250124
        }

        private init(
            name: OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124.Name,
            type: OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?
        ) {
            self.name = name
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextEditor20250124: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124.Name
        public let type: OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.cacheControl = cacheControl
            self.name = .strReplaceEditor
            self.type = .textEditor20250124
        }

        private init(
            name: OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124.Name,
            type: OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?
        ) {
            self.name = name
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearch20250305: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305.Name
        public let type: OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305.TypeValue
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
            name: OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305.Name,
            type: OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305.TypeValue,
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

extension OpenRouterContracts2.Messages.Request.Create.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearch20260209: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.Name
        public let type: OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.TypeValue
        public var allowedCallers: [OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.AllowedCallers]?
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var maxUses: Int64?
        public var userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?

        public init(
            allowedCallers: [OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.AllowedCallers]? = nil,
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
            name: OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.Name,
            type: OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.TypeValue,
            allowedCallers: [OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209.AllowedCallers]?,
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

extension OpenRouterContracts2.Messages.Request.Create.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Advisor20260301: Hashable, Sendable, JSON.Coded {
        public var model: String
        public let name: OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.Name
        public let type: OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.TypeValue
        public var allowedCallers: [OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.AllowedCallers]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var caching: OpenRouter.AnthropicCacheControlDirective?
        public var deferLoading: Bool?
        public var maxUses: Int64?

        public init(
            model: String,
            allowedCallers: [OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.AllowedCallers]? = nil,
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
            name: OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.Name,
            type: OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.TypeValue,
            allowedCallers: [OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301.AllowedCallers]?,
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

extension OpenRouterContracts2.Messages.Request.Create.Tools {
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

extension OpenRouterContracts2.Messages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextManagement: Hashable, Sendable, JSON.Coded {
        public var edits: [OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits]?

        public init(edits: [OpenRouterContracts2.Messages.Request.Create.ContextManagement.Edits]? = nil) {
            self.edits = edits
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var userId: String?

        public init(userId: String? = nil) {
            self.userId = userId
        }
    }
}

extension OpenRouterContracts2.Messages.Request.Create {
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

extension OpenRouterContracts2.Messages.Request.Create {
    public enum Route: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fallback
        case sort
        case other(String)
    }
}

extension OpenRouterContracts2.Messages.Request.Create {
    public enum Speed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fast
        case standard
        case other(String)
    }
}

extension OpenRouterContracts2.Messages.Request.Create {
    public enum System: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.AnthropicTextBlockParam])
        case other(JSON)
    }
}

extension OpenRouterContracts2.Messages.Request.Create {
    public enum Thinking: Hashable, Sendable, JSON.Coded {
        indirect case enabled(OpenRouterContracts2.Messages.Request.Create.Thinking.Enabled)
        indirect case disabled(OpenRouterContracts2.Messages.Request.Create.Thinking.Disabled)
        indirect case adaptive(OpenRouterContracts2.Messages.Request.Create.Thinking.Adaptive)
        indirect case betweenTools(OpenRouterContracts2.Messages.Request.Create.Thinking.BetweenTools)
        case other(JSON)
    }
}

extension OpenRouterContracts2.Messages.Request.Create {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case auto(OpenRouterContracts2.Messages.Request.Create.ToolChoice.Auto)
        indirect case any(OpenRouterContracts2.Messages.Request.Create.ToolChoice.`Any`)
        indirect case none(OpenRouterContracts2.Messages.Request.Create.ToolChoice.None)
        indirect case tool(OpenRouterContracts2.Messages.Request.Create.ToolChoice.Tool)
        case other(JSON)
    }
}

extension OpenRouterContracts2.Messages.Request.Create {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case custom(OpenRouterContracts2.Messages.Request.Create.Tools.Custom)
        indirect case bash20250124(OpenRouterContracts2.Messages.Request.Create.Tools.Bash20250124)
        indirect case textEditor20250124(OpenRouterContracts2.Messages.Request.Create.Tools.TextEditor20250124)
        indirect case webSearch20250305(OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20250305)
        indirect case webSearch20260209(OpenRouterContracts2.Messages.Request.Create.Tools.WebSearch20260209)
        indirect case advisor20260301(OpenRouterContracts2.Messages.Request.Create.Tools.Advisor20260301)
        indirect case bashServerTool(OpenRouter.BashServerTool)
        indirect case datetimeServerTool(OpenRouter.DatetimeServerTool)
        indirect case imageGenerationServerToolOpenRouter(OpenRouter.ImageGenerationServerToolOpenRouter)
        indirect case messagesSearchModelsServerTool(OpenRouter.MessagesSearchModelsServerTool)
        indirect case webFetchServerTool(OpenRouter.WebFetchServerTool)
        indirect case openRouterWebSearchServerTool(OpenRouter.OpenRouterWebSearchServerTool)
        indirect case object(OpenRouterContracts2.Messages.Request.Create.Tools.Object)
        indirect case anthropicToolSearchToolBm25(OpenRouter.AnthropicToolSearchToolBm25)
        indirect case anthropicToolSearchToolRegex(OpenRouter.AnthropicToolSearchToolRegex)
        indirect case shellServerToolOpenRouter(OpenRouter.ShellServerToolOpenRouter)
        indirect case toolSearchServerTool(OpenRouter.ToolSearchServerTool)
        case other(JSON)
    }
}
