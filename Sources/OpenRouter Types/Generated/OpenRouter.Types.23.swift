public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesMessageParam: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.MessagesMessageParam.Content
        public var role: OpenRouter.MessagesMessageParam.Role
        public var clearAt: OpenRouter.MessagesMessageParam.ClearAt?
        public var outputConfig: OpenRouter.AnthropicMessageOutputConfig?

        public init(
            content: OpenRouter.MessagesMessageParam.Content,
            role: OpenRouter.MessagesMessageParam.Role,
            clearAt: OpenRouter.MessagesMessageParam.ClearAt? = nil,
            outputConfig: OpenRouter.AnthropicMessageOutputConfig? = nil
        ) {
            self.content = content
            self.role = role
            self.clearAt = clearAt
            self.outputConfig = outputConfig
        }
    }
}

extension OpenRouter.MessagesMessageParam.ClearAt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "next_user_message": .nextUserMessage
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nextUserMessage: "next_user_message"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolUse.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolUse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolUse = "tool_use"
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.ToolReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.ToolReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolReference = "tool_reference"
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("search_result") { return .anthropicSearchResultBlockParam(try OpenRouter.AnthropicSearchResultBlockParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .anthropicTextBlockParam(try OpenRouter.AnthropicTextBlockParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .anthropicImageBlockParam(try OpenRouter.AnthropicImageBlockParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_reference") {
                    return .toolReference(try OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.ToolReference.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("document") { return .anthropicDocumentBlockParam(try OpenRouter.AnthropicDocumentBlockParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicTextBlockParam(let value): try OpenRouter.AnthropicTextBlockParam.coder.json(value)
                case .anthropicImageBlockParam(let value): try OpenRouter.AnthropicImageBlockParam.coder.json(value)
                case .toolReference(let value): try OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.ToolReference.coder.json(value)
                case .anthropicSearchResultBlockParam(let value): try OpenRouter.AnthropicSearchResultBlockParam.coder.json(value)
                case .anthropicDocumentBlockParam(let value): try OpenRouter.AnthropicDocumentBlockParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolReference: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public let type: OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.ToolReference.TypeValue

        public init(toolName: String) {
            self.toolName = toolName
            self.type = .toolReference
        }

        private init(toolName: String, type: OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.ToolReference.TypeValue) {
            self.toolName = toolName
            self.type = type
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case anthropicTextBlockParam(OpenRouter.AnthropicTextBlockParam)
        indirect case anthropicImageBlockParam(OpenRouter.AnthropicImageBlockParam)
        indirect case toolReference(OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List.ToolReference)
        indirect case anthropicSearchResultBlockParam(OpenRouter.AnthropicSearchResultBlockParam)
        indirect case anthropicDocumentBlockParam(OpenRouter.AnthropicDocumentBlockParam)
        case other(JSON)
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content.List])
        case other(JSON)
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolResult = "tool_result"
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.Thinking.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.Thinking {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thinking
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.RedactedThinking.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.RedactedThinking {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redactedThinking = "redacted_thinking"
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.ServerToolUse.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.ServerToolUse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serverToolUse = "server_tool_use"
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_tool_input": .invalidToolInput
            case "unavailable": .unavailable
            case "max_uses_exceeded": .maxUsesExceeded
            case "too_many_requests": .tooManyRequests
            case "query_too_long": .queryTooLong
            case "request_too_large": .requestTooLarge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidToolInput: "invalid_tool_input"
        case .unavailable: "unavailable"
        case .maxUsesExceeded: "max_uses_exceeded"
        case .tooManyRequests: "too_many_requests"
        case .queryTooLong: "query_too_long"
        case .requestTooLarge: "request_too_large"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidToolInput
        case unavailable
        case maxUsesExceeded
        case tooManyRequests
        case queryTooLong
        case requestTooLarge
        case other(String)
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchToolResultError = "web_search_tool_result_error"
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("web_search_tool_result_error") {
                    return .webSearchToolResultError(try OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(OpenRouter.AnthropicWebSearchResultBlockParam.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(OpenRouter.AnthropicWebSearchResultBlockParam.coder).json(value)
                case .webSearchToolResultError(let value): try OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchToolResultError: Hashable, Sendable, JSON.Coded {
        public var errorCode: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.ErrorCode
        public let type: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.TypeValue

        public init(errorCode: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.ErrorCode) {
            self.errorCode = errorCode
            self.type = .webSearchToolResultError
        }

        private init(
            errorCode: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.ErrorCode,
            type: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError.TypeValue
        ) {
            self.errorCode = errorCode
            self.type = type
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case list([OpenRouter.AnthropicWebSearchResultBlockParam])
        indirect case webSearchToolResultError(OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content.WebSearchToolResultError)
        case other(JSON)
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchToolResult = "web_search_tool_result"
    }
}

extension OpenRouter.MessagesMessageParam.Content.List.Compaction.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMessageParam.Content.List.Compaction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}

extension OpenRouter.MessagesMessageParam.Content.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("search_result") { return .anthropicSearchResultBlockParam(try OpenRouter.AnthropicSearchResultBlockParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_tool_use") { return .messagesMcpToolUseBlock(try OpenRouter.MessagesMcpToolUseBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_use") { return .toolUse(try OpenRouter.MessagesMessageParam.Content.List.ToolUse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("thinking") { return .thinking(try OpenRouter.MessagesMessageParam.Content.List.Thinking.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("server_tool_use") { return .serverToolUse(try OpenRouter.MessagesMessageParam.Content.List.ServerToolUse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_tool_result") {
                    return .webSearchToolResult(try OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("advisor_tool_result") { return .messagesAdvisorToolResultBlock(try OpenRouter.MessagesAdvisorToolResultBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter_shell_tool_result") {
                    return .messagesShellToolResultBlock(try OpenRouter.MessagesShellToolResultBlock.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter_bash_tool_result") { return .messagesBashToolResultBlock(try OpenRouter.MessagesBashToolResultBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter_tool_search_result") {
                    return .orAnthropicToolSearchResultParam(try OpenRouter.ORAnthropicToolSearchResultParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_search_tool_result") {
                    return .messagesToolSearchToolResultBlock(try OpenRouter.MessagesToolSearchToolResultBlock.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") { return .anthropicTextBlockParam(try OpenRouter.AnthropicTextBlockParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .anthropicImageBlockParam(try OpenRouter.AnthropicImageBlockParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("document") { return .anthropicDocumentBlockParam(try OpenRouter.AnthropicDocumentBlockParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_result") { return .toolResult(try OpenRouter.MessagesMessageParam.Content.List.ToolResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redacted_thinking") {
                    return .redactedThinking(try OpenRouter.MessagesMessageParam.Content.List.RedactedThinking.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_addition") { return .messagesToolAdditionBlock(try OpenRouter.MessagesToolAdditionBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_removal") { return .messagesToolRemovalBlock(try OpenRouter.MessagesToolRemovalBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_tool_result") { return .messagesMcpToolResultBlock(try OpenRouter.MessagesMcpToolResultBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .compaction(try OpenRouter.MessagesMessageParam.Content.List.Compaction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicTextBlockParam(let value): try OpenRouter.AnthropicTextBlockParam.coder.json(value)
                case .anthropicImageBlockParam(let value): try OpenRouter.AnthropicImageBlockParam.coder.json(value)
                case .anthropicDocumentBlockParam(let value): try OpenRouter.AnthropicDocumentBlockParam.coder.json(value)
                case .toolUse(let value): try OpenRouter.MessagesMessageParam.Content.List.ToolUse.coder.json(value)
                case .toolResult(let value): try OpenRouter.MessagesMessageParam.Content.List.ToolResult.coder.json(value)
                case .thinking(let value): try OpenRouter.MessagesMessageParam.Content.List.Thinking.coder.json(value)
                case .redactedThinking(let value): try OpenRouter.MessagesMessageParam.Content.List.RedactedThinking.coder.json(value)
                case .serverToolUse(let value): try OpenRouter.MessagesMessageParam.Content.List.ServerToolUse.coder.json(value)
                case .webSearchToolResult(let value): try OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.coder.json(value)
                case .anthropicSearchResultBlockParam(let value): try OpenRouter.AnthropicSearchResultBlockParam.coder.json(value)
                case .compaction(let value): try OpenRouter.MessagesMessageParam.Content.List.Compaction.coder.json(value)
                case .messagesAdvisorToolResultBlock(let value): try OpenRouter.MessagesAdvisorToolResultBlock.coder.json(value)
                case .messagesToolAdditionBlock(let value): try OpenRouter.MessagesToolAdditionBlock.coder.json(value)
                case .messagesToolRemovalBlock(let value): try OpenRouter.MessagesToolRemovalBlock.coder.json(value)
                case .messagesShellToolResultBlock(let value): try OpenRouter.MessagesShellToolResultBlock.coder.json(value)
                case .messagesBashToolResultBlock(let value): try OpenRouter.MessagesBashToolResultBlock.coder.json(value)
                case .orAnthropicToolSearchResultParam(let value): try OpenRouter.ORAnthropicToolSearchResultParam.coder.json(value)
                case .messagesToolSearchToolResultBlock(let value): try OpenRouter.MessagesToolSearchToolResultBlock.coder.json(value)
                case .messagesMcpToolUseBlock(let value): try OpenRouter.MessagesMcpToolUseBlock.coder.json(value)
                case .messagesMcpToolResultBlock(let value): try OpenRouter.MessagesMcpToolResultBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesMessageParam.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolUse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: OpenRouter.MessagesMessageParam.Content.List.ToolUse.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var input: JSON?

        public init(id: String, name: String, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil, input: JSON? = nil) {
            self.id = id
            self.name = name
            self.cacheControl = cacheControl
            self.input = input
            self.type = .toolUse
        }

        private init(id: String, name: String, type: OpenRouter.MessagesMessageParam.Content.List.ToolUse.TypeValue, cacheControl: OpenRouter.AnthropicCacheControlDirective?, input: JSON?) {
            self.id = id
            self.name = name
            self.type = type
            self.cacheControl = cacheControl
            self.input = input
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResult: Hashable, Sendable, JSON.Coded {
        public var toolUseId: String
        public let type: OpenRouter.MessagesMessageParam.Content.List.ToolResult.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var content: OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content?
        public var isError: Bool?

        public init(
            toolUseId: String,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            content: OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content? = nil,
            isError: Bool? = nil
        ) {
            self.toolUseId = toolUseId
            self.cacheControl = cacheControl
            self.content = content
            self.isError = isError
            self.type = .toolResult
        }

        private init(
            toolUseId: String,
            type: OpenRouter.MessagesMessageParam.Content.List.ToolResult.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            content: OpenRouter.MessagesMessageParam.Content.List.ToolResult.Content?,
            isError: Bool?
        ) {
            self.toolUseId = toolUseId
            self.type = type
            self.cacheControl = cacheControl
            self.content = content
            self.isError = isError
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thinking: Hashable, Sendable, JSON.Coded {
        public var signature: String
        public var thinking: String
        public let type: OpenRouter.MessagesMessageParam.Content.List.Thinking.TypeValue

        public init(signature: String, thinking: String) {
            self.signature = signature
            self.thinking = thinking
            self.type = .thinking
        }

        private init(signature: String, thinking: String, type: OpenRouter.MessagesMessageParam.Content.List.Thinking.TypeValue) {
            self.signature = signature
            self.thinking = thinking
            self.type = type
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedactedThinking: Hashable, Sendable, JSON.Coded {
        public var data: String
        public let type: OpenRouter.MessagesMessageParam.Content.List.RedactedThinking.TypeValue

        public init(data: String) {
            self.data = data
            self.type = .redactedThinking
        }

        private init(data: String, type: OpenRouter.MessagesMessageParam.Content.List.RedactedThinking.TypeValue) {
            self.data = data
            self.type = type
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolUse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: OpenRouter.MessagesMessageParam.Content.List.ServerToolUse.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var input: JSON?

        public init(id: String, name: String, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil, input: JSON? = nil) {
            self.id = id
            self.name = name
            self.cacheControl = cacheControl
            self.input = input
            self.type = .serverToolUse
        }

        private init(id: String, name: String, type: OpenRouter.MessagesMessageParam.Content.List.ServerToolUse.TypeValue, cacheControl: OpenRouter.AnthropicCacheControlDirective?, input: JSON?) {
            self.id = id
            self.name = name
            self.type = type
            self.cacheControl = cacheControl
            self.input = input
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchToolResult: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content
        public var toolUseId: String
        public let type: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(content: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content, toolUseId: String, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.content = content
            self.toolUseId = toolUseId
            self.cacheControl = cacheControl
            self.type = .webSearchToolResult
        }

        private init(
            content: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.Content,
            toolUseId: String,
            type: OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?
        ) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compaction: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.MessagesMessageParam.Content.List.Compaction.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var content: String?
        public var encryptedContent: String?
        public var signature: String?

        public init(cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil, content: String? = nil, encryptedContent: String? = nil, signature: String? = nil) {
            self.cacheControl = cacheControl
            self.content = content
            self.encryptedContent = encryptedContent
            self.signature = signature
            self.type = .compaction
        }

        private init(
            type: OpenRouter.MessagesMessageParam.Content.List.Compaction.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            content: String?,
            encryptedContent: String?,
            signature: String?
        ) {
            self.type = type
            self.cacheControl = cacheControl
            self.content = content
            self.encryptedContent = encryptedContent
            self.signature = signature
        }
    }
}

extension OpenRouter.MessagesMessageParam.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.MessagesMessageParam.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.MessagesMessageParam.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesMessageParam.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case anthropicTextBlockParam(OpenRouter.AnthropicTextBlockParam)
        indirect case anthropicImageBlockParam(OpenRouter.AnthropicImageBlockParam)
        indirect case anthropicDocumentBlockParam(OpenRouter.AnthropicDocumentBlockParam)
        indirect case toolUse(OpenRouter.MessagesMessageParam.Content.List.ToolUse)
        indirect case toolResult(OpenRouter.MessagesMessageParam.Content.List.ToolResult)
        indirect case thinking(OpenRouter.MessagesMessageParam.Content.List.Thinking)
        indirect case redactedThinking(OpenRouter.MessagesMessageParam.Content.List.RedactedThinking)
        indirect case serverToolUse(OpenRouter.MessagesMessageParam.Content.List.ServerToolUse)
        indirect case webSearchToolResult(OpenRouter.MessagesMessageParam.Content.List.WebSearchToolResult)
        indirect case anthropicSearchResultBlockParam(OpenRouter.AnthropicSearchResultBlockParam)
        indirect case compaction(OpenRouter.MessagesMessageParam.Content.List.Compaction)
        indirect case messagesAdvisorToolResultBlock(OpenRouter.MessagesAdvisorToolResultBlock)
        indirect case messagesToolAdditionBlock(OpenRouter.MessagesToolAdditionBlock)
        indirect case messagesToolRemovalBlock(OpenRouter.MessagesToolRemovalBlock)
        indirect case messagesShellToolResultBlock(OpenRouter.MessagesShellToolResultBlock)
        indirect case messagesBashToolResultBlock(OpenRouter.MessagesBashToolResultBlock)
        indirect case orAnthropicToolSearchResultParam(OpenRouter.ORAnthropicToolSearchResultParam)
        indirect case messagesToolSearchToolResultBlock(OpenRouter.MessagesToolSearchToolResultBlock)
        indirect case messagesMcpToolUseBlock(OpenRouter.MessagesMcpToolUseBlock)
        indirect case messagesMcpToolResultBlock(OpenRouter.MessagesMcpToolResultBlock)
        case other(JSON)
    }
}

extension OpenRouter.MessagesMessageParam.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesMessageParam {
    public enum ClearAt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nextUserMessage
        case never
        case other(String)
    }
}

extension OpenRouter.MessagesMessageParam {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.MessagesMessageParam.Content.List])
        case other(JSON)
    }
}

extension OpenRouter.MessagesMessageParam {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case other(String)
    }
}
