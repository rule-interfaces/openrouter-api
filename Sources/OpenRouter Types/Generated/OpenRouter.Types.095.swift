public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesContentBlockStartEvent: Hashable, Sendable, JSON.Coded {
        public var contentBlock: OpenRouter.MessagesContentBlockStartEvent.ContentBlock
        public var index: Int64
        public let type: OpenRouter.MessagesContentBlockStartEvent.TypeValue

        public init(contentBlock: OpenRouter.MessagesContentBlockStartEvent.ContentBlock, index: Int64) {
            self.contentBlock = contentBlock
            self.index = index
            self.type = .contentBlockStart
        }

        private init(contentBlock: OpenRouter.MessagesContentBlockStartEvent.ContentBlock, index: Int64, type: OpenRouter.MessagesContentBlockStartEvent.TypeValue) {
            self.contentBlock = contentBlock
            self.index = index
            self.type = type
        }
    }
}

extension OpenRouter.MessagesContentBlockStartEvent.ContentBlock.Compaction.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockStartEvent.ContentBlock.Compaction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}

extension OpenRouter.MessagesContentBlockStartEvent.ContentBlock {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tool_use") { return .anthropicToolUseBlock(try OpenRouter.AnthropicToolUseBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_tool_result") { return .anthropicWebSearchToolResult(try OpenRouter.AnthropicWebSearchToolResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_fetch_tool_result") { return .anthropicWebFetchToolResult(try OpenRouter.AnthropicWebFetchToolResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("thinking") { return .anthropicThinkingBlock(try OpenRouter.AnthropicThinkingBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("server_tool_use") { return .orAnthropicServerToolUseBlock(try OpenRouter.ORAnthropicServerToolUseBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_execution_tool_result") {
                    return .anthropicCodeExecutionToolResult(try OpenRouter.AnthropicCodeExecutionToolResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("bash_code_execution_tool_result") {
                    return .anthropicBashCodeExecutionToolResult(try OpenRouter.AnthropicBashCodeExecutionToolResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text_editor_code_execution_tool_result") {
                    return .anthropicTextEditorCodeExecutionToolResult(try OpenRouter.AnthropicTextEditorCodeExecutionToolResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_search_tool_result") { return .anthropicToolSearchToolResult(try OpenRouter.AnthropicToolSearchToolResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("advisor_tool_result") { return .anthropicAdvisorToolResult(try OpenRouter.AnthropicAdvisorToolResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter_shell_tool_result") { return .orAnthropicShellToolResult(try OpenRouter.ORAnthropicShellToolResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter_bash_tool_result") { return .orAnthropicBashToolResult(try OpenRouter.ORAnthropicBashToolResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter_tool_search_result") {
                    return .orAnthropicToolSearchResult(try OpenRouter.ORAnthropicToolSearchResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") { return .anthropicTextBlock(try OpenRouter.AnthropicTextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redacted_thinking") { return .anthropicRedactedThinkingBlock(try OpenRouter.AnthropicRedactedThinkingBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("container_upload") { return .anthropicContainerUpload(try OpenRouter.AnthropicContainerUpload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") {
                    do throws(JSON.Error) {
                        return .anthropicCompactionBlock(try OpenRouter.AnthropicCompactionBlock.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("compaction") { return .compaction(try OpenRouter.MessagesContentBlockStartEvent.ContentBlock.Compaction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicTextBlock(let value): try OpenRouter.AnthropicTextBlock.coder.json(value)
                case .anthropicToolUseBlock(let value): try OpenRouter.AnthropicToolUseBlock.coder.json(value)
                case .anthropicThinkingBlock(let value): try OpenRouter.AnthropicThinkingBlock.coder.json(value)
                case .anthropicRedactedThinkingBlock(let value): try OpenRouter.AnthropicRedactedThinkingBlock.coder.json(value)
                case .orAnthropicServerToolUseBlock(let value): try OpenRouter.ORAnthropicServerToolUseBlock.coder.json(value)
                case .anthropicWebSearchToolResult(let value): try OpenRouter.AnthropicWebSearchToolResult.coder.json(value)
                case .anthropicWebFetchToolResult(let value): try OpenRouter.AnthropicWebFetchToolResult.coder.json(value)
                case .anthropicCodeExecutionToolResult(let value): try OpenRouter.AnthropicCodeExecutionToolResult.coder.json(value)
                case .anthropicBashCodeExecutionToolResult(let value): try OpenRouter.AnthropicBashCodeExecutionToolResult.coder.json(value)
                case .anthropicTextEditorCodeExecutionToolResult(let value): try OpenRouter.AnthropicTextEditorCodeExecutionToolResult.coder.json(value)
                case .anthropicToolSearchToolResult(let value): try OpenRouter.AnthropicToolSearchToolResult.coder.json(value)
                case .anthropicContainerUpload(let value): try OpenRouter.AnthropicContainerUpload.coder.json(value)
                case .anthropicCompactionBlock(let value): try OpenRouter.AnthropicCompactionBlock.coder.json(value)
                case .anthropicAdvisorToolResult(let value): try OpenRouter.AnthropicAdvisorToolResult.coder.json(value)
                case .orAnthropicShellToolResult(let value): try OpenRouter.ORAnthropicShellToolResult.coder.json(value)
                case .orAnthropicBashToolResult(let value): try OpenRouter.ORAnthropicBashToolResult.coder.json(value)
                case .orAnthropicToolSearchResult(let value): try OpenRouter.ORAnthropicToolSearchResult.coder.json(value)
                case .compaction(let value): try OpenRouter.MessagesContentBlockStartEvent.ContentBlock.Compaction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesContentBlockStartEvent.ContentBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compaction: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.MessagesContentBlockStartEvent.ContentBlock.Compaction.TypeValue
        public var content: String?
        public var encryptedContent: String?
        public var signature: String?

        public init(content: String? = nil, encryptedContent: String? = nil, signature: String? = nil) {
            self.content = content
            self.encryptedContent = encryptedContent
            self.signature = signature
            self.type = .compaction
        }

        private init(type: OpenRouter.MessagesContentBlockStartEvent.ContentBlock.Compaction.TypeValue, content: String?, encryptedContent: String?, signature: String?) {
            self.type = type
            self.content = content
            self.encryptedContent = encryptedContent
            self.signature = signature
        }
    }
}

extension OpenRouter.MessagesContentBlockStartEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockStartEvent {
    public enum ContentBlock: Hashable, Sendable, JSON.Coded {
        indirect case anthropicTextBlock(OpenRouter.AnthropicTextBlock)
        indirect case anthropicToolUseBlock(OpenRouter.AnthropicToolUseBlock)
        indirect case anthropicThinkingBlock(OpenRouter.AnthropicThinkingBlock)
        indirect case anthropicRedactedThinkingBlock(OpenRouter.AnthropicRedactedThinkingBlock)
        indirect case orAnthropicServerToolUseBlock(OpenRouter.ORAnthropicServerToolUseBlock)
        indirect case anthropicWebSearchToolResult(OpenRouter.AnthropicWebSearchToolResult)
        indirect case anthropicWebFetchToolResult(OpenRouter.AnthropicWebFetchToolResult)
        indirect case anthropicCodeExecutionToolResult(OpenRouter.AnthropicCodeExecutionToolResult)
        indirect case anthropicBashCodeExecutionToolResult(OpenRouter.AnthropicBashCodeExecutionToolResult)
        indirect case anthropicTextEditorCodeExecutionToolResult(OpenRouter.AnthropicTextEditorCodeExecutionToolResult)
        indirect case anthropicToolSearchToolResult(OpenRouter.AnthropicToolSearchToolResult)
        indirect case anthropicContainerUpload(OpenRouter.AnthropicContainerUpload)
        indirect case anthropicCompactionBlock(OpenRouter.AnthropicCompactionBlock)
        indirect case anthropicAdvisorToolResult(OpenRouter.AnthropicAdvisorToolResult)
        indirect case orAnthropicShellToolResult(OpenRouter.ORAnthropicShellToolResult)
        indirect case orAnthropicBashToolResult(OpenRouter.ORAnthropicBashToolResult)
        indirect case orAnthropicToolSearchResult(OpenRouter.ORAnthropicToolSearchResult)
        indirect case compaction(OpenRouter.MessagesContentBlockStartEvent.ContentBlock.Compaction)
        case other(JSON)
    }
}

extension OpenRouter.MessagesContentBlockStartEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentBlockStart = "content_block_start"
    }
}
