public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    public enum Inputs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.Inputs.List])
        case other(JSON)
    }
}

extension OpenRouter.Inputs.List.Message.Content.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .responseOutputText(try OpenRouter.ResponseOutputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .openAiResponsesRefusalContent(try OpenRouter.OpenAIResponsesRefusalContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseOutputText(let value): try OpenRouter.ResponseOutputText.coder.json(value)
                case .openAiResponsesRefusalContent(let value): try OpenRouter.OpenAIResponsesRefusalContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.Inputs.List.Message.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(OpenRouter.Inputs.List.Message.Content.List.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(OpenRouter.Inputs.List.Message.Content.List.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.Inputs.List.Message.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case responseOutputText(OpenRouter.ResponseOutputText)
        indirect case openAiResponsesRefusalContent(OpenRouter.OpenAIResponsesRefusalContent)
        case other(JSON)
    }
}

extension OpenRouter.Inputs.List.Message.Phase {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("commentary")].contains(json) { return .commentary(try String.coder.parse(json: json)) }
                if json.isString && [.string("final_answer")].contains(json) { return .finalAnswer(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .commentary(let value): try String.coder.json(value)
                case .finalAnswer(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.Inputs.List.Message.Role {
    public var description: String { rawValue }
}

extension OpenRouter.Inputs.List.Message.Status {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("completed")].contains(json) { return .completed(try String.coder.parse(json: json)) }
                if json.isString && [.string("incomplete")].contains(json) { return .incomplete(try String.coder.parse(json: json)) }
                if json.isString && [.string("in_progress")].contains(json) { return .inProgress(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .completed(let value): try String.coder.json(value)
                case .incomplete(let value): try String.coder.json(value)
                case .inProgress(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.Inputs.List.Message.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.Inputs.List.Message {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case list([OpenRouter.Inputs.List.Message.Content.List])
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.Inputs.List.Message {
    public enum Phase: Hashable, Sendable, JSON.Coded {
        indirect case commentary(String)
        indirect case finalAnswer(String)
        case other(JSON)
    }
}

extension OpenRouter.Inputs.List.Message {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenRouter.Inputs.List.Message {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case completed(String)
        indirect case incomplete(String)
        indirect case inProgress(String)
        case other(JSON)
    }
}

extension OpenRouter.Inputs.List.Message {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenRouter.Inputs.List.Reasoning.Status {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("completed")].contains(json) { return .completed(try String.coder.parse(json: json)) }
                if json.isString && [.string("incomplete")].contains(json) { return .incomplete(try String.coder.parse(json: json)) }
                if json.isString && [.string("in_progress")].contains(json) { return .inProgress(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .completed(let value): try String.coder.json(value)
                case .incomplete(let value): try String.coder.json(value)
                case .inProgress(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.Inputs.List.Reasoning.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.Inputs.List.Reasoning {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case completed(String)
        indirect case incomplete(String)
        indirect case inProgress(String)
        case other(JSON)
    }
}

extension OpenRouter.Inputs.List.Reasoning {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}

extension OpenRouter.Inputs.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["execution"] == .string("client") && json["status"] == .string("completed") && json["type"] == .string("video_read_call_output") {
                    return .videoReadCallOutputItem(try OpenRouter.VideoReadCallOutputItem.coder.parse(json: json))
                }
                if json.isObject && json["status"] == .string("completed") && json["type"] == .string("openrouter:armor_blocked") {
                    return .outputArmorBlockedItem(try OpenRouter.OutputArmorBlockedItem.coder.parse(json: json))
                }
                if json.isObject && json["execution"] == .string("client") && json["type"] == .string("video_read_call") {
                    return .videoReadCallItem(try OpenRouter.VideoReadCallItem.coder.parse(json: json))
                }
                if json.isObject && json["execution"] == .string("client") && json["type"] == .string("video_metadata_call_output") {
                    return .videoMetadataCallOutputItem(try OpenRouter.VideoMetadataCallOutputItem.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("assistant") && json["type"] == .string("message") { return .message(try OpenRouter.Inputs.List.Message.coder.parse(json: json)) }
                if json.isObject && json["execution"] == .string("client") && json["type"] == .string("video_metadata_call") {
                    return .videoMetadataCallItem(try OpenRouter.VideoMetadataCallItem.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("local_shell_call") { return .localShellCallItem(try OpenRouter.LocalShellCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_request") { return .mcpApprovalRequestItem(try OpenRouter.McpApprovalRequestItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_call") { return .mcpCallItem(try OpenRouter.McpCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .functionCallItem(try OpenRouter.FunctionCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch_call") { return .applyPatchCallItem(try OpenRouter.ApplyPatchCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search_call") { return .outputFileSearchCallItem(try OpenRouter.OutputFileSearchCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_call") { return .outputComputerCallItem(try OpenRouter.OutputComputerCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:datetime") { return .outputDatetimeItem(try OpenRouter.OutputDatetimeItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .mcpListToolsItem(try OpenRouter.McpListToolsItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") { return .customToolCallItem(try OpenRouter.CustomToolCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent_message") { return .agentMessageItem(try OpenRouter.AgentMessageItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_deadline") { return .reasoningDeadlineItem(try OpenRouter.ReasoningDeadlineItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call_output") { return .clockCallOutputItem(try OpenRouter.ClockCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_output") { return .toolSearchOutputItem(try OpenRouter.ToolSearchOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning") {
                    do throws(JSON.Error) {
                        return .reasoningItem(try OpenRouter.ReasoningItem.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("function_call_output") { return .functionCallOutputItem(try OpenRouter.FunctionCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch_call_output") { return .applyPatchCallOutputItem(try OpenRouter.ApplyPatchCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_call") { return .outputWebSearchCallItem(try OpenRouter.OutputWebSearchCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation_call") { return .outputImageGenerationCallItem(try OpenRouter.OutputImageGenerationCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter_call") { return .outputCodeInterpreterCallItem(try OpenRouter.OutputCodeInterpreterCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local_shell_call_output") { return .localShellCallOutputItem(try OpenRouter.LocalShellCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call") { return .shellCallItem(try OpenRouter.ShellCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call_output") { return .shellCallOutputItem(try OpenRouter.ShellCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_response") { return .mcpApprovalResponseItem(try OpenRouter.McpApprovalResponseItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call_output") { return .customToolCallOutputItem(try OpenRouter.CustomToolCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("additional_tools") { return .additionalToolsItem(try OpenRouter.AdditionalToolsItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("current_time_reminder") { return .currentTimeReminderItem(try OpenRouter.CurrentTimeReminderItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call") { return .clockCallItem(try OpenRouter.ClockCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_call") { return .toolSearchCallItem(try OpenRouter.ToolSearchCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning") { return .reasoning(try OpenRouter.Inputs.List.Reasoning.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:web_search") { return .outputWebSearchServerToolItem(try OpenRouter.OutputWebSearchServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:code_interpreter") {
                    return .outputCodeInterpreterServerToolItem(try OpenRouter.OutputCodeInterpreterServerToolItem.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:file_search") { return .outputFileSearchServerToolItem(try OpenRouter.OutputFileSearchServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:image_generation") {
                    return .outputImageGenerationServerToolItem(try OpenRouter.OutputImageGenerationServerToolItem.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:browser_use") { return .outputBrowserUseServerToolItem(try OpenRouter.OutputBrowserUseServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:bash") { return .outputBashServerToolItem(try OpenRouter.OutputBashServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:text_editor") { return .outputTextEditorServerToolItem(try OpenRouter.OutputTextEditorServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:apply_patch") { return .outputApplyPatchServerToolItem(try OpenRouter.OutputApplyPatchServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:web_fetch") { return .outputWebFetchServerToolItem(try OpenRouter.OutputWebFetchServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:tool_search") { return .outputToolSearchServerToolItem(try OpenRouter.OutputToolSearchServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:memory") { return .outputMemoryServerToolItem(try OpenRouter.OutputMemoryServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:experimental__search_models") {
                    return .outputSearchModelsServerToolItem(try OpenRouter.OutputSearchModelsServerToolItem.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:fusion") { return .outputFusionServerToolItem(try OpenRouter.OutputFusionServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:advisor") { return .outputAdvisorServerToolItem(try OpenRouter.OutputAdvisorServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:subagent") { return .outputSubagentServerToolItem(try OpenRouter.OutputSubagentServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:files") { return .outputFilesServerToolItem(try OpenRouter.OutputFilesServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:shell") { return .outputShellServerToolItem(try OpenRouter.OutputShellServerToolItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .compactionItem(try OpenRouter.CompactionItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("item_reference") { return .itemReferenceItem(try OpenRouter.ItemReferenceItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("configuration_update") {
                    do throws(JSON.Error) {
                        return .configurationUpdateItem(try OpenRouter.ConfigurationUpdateItem.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("configuration_update") {
                    return .persistentConfigurationUpdateItem(try OpenRouter.PersistentConfigurationUpdateItem.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("compaction_trigger") { return .compactionTriggerItem(try OpenRouter.CompactionTriggerItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("context_compaction") { return .contextCompactionItem(try OpenRouter.ContextCompactionItem.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["role"]) {
                    do throws(JSON.Error) {
                        return .easyInputMessage(try OpenRouter.EasyInputMessage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenRouter.has(json, ["role"]) { return .inputMessageItem(try OpenRouter.InputMessageItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reasoningItem(let value): try OpenRouter.ReasoningItem.coder.json(value)
                case .easyInputMessage(let value): try OpenRouter.EasyInputMessage.coder.json(value)
                case .inputMessageItem(let value): try OpenRouter.InputMessageItem.coder.json(value)
                case .functionCallItem(let value): try OpenRouter.FunctionCallItem.coder.json(value)
                case .functionCallOutputItem(let value): try OpenRouter.FunctionCallOutputItem.coder.json(value)
                case .applyPatchCallItem(let value): try OpenRouter.ApplyPatchCallItem.coder.json(value)
                case .applyPatchCallOutputItem(let value): try OpenRouter.ApplyPatchCallOutputItem.coder.json(value)
                case .message(let value): try OpenRouter.Inputs.List.Message.coder.json(value)
                case .reasoning(let value): try OpenRouter.Inputs.List.Reasoning.coder.json(value)
                case .outputWebSearchCallItem(let value): try OpenRouter.OutputWebSearchCallItem.coder.json(value)
                case .outputFileSearchCallItem(let value): try OpenRouter.OutputFileSearchCallItem.coder.json(value)
                case .outputImageGenerationCallItem(let value): try OpenRouter.OutputImageGenerationCallItem.coder.json(value)
                case .outputCodeInterpreterCallItem(let value): try OpenRouter.OutputCodeInterpreterCallItem.coder.json(value)
                case .outputComputerCallItem(let value): try OpenRouter.OutputComputerCallItem.coder.json(value)
                case .outputDatetimeItem(let value): try OpenRouter.OutputDatetimeItem.coder.json(value)
                case .outputWebSearchServerToolItem(let value): try OpenRouter.OutputWebSearchServerToolItem.coder.json(value)
                case .outputCodeInterpreterServerToolItem(let value): try OpenRouter.OutputCodeInterpreterServerToolItem.coder.json(value)
                case .outputFileSearchServerToolItem(let value): try OpenRouter.OutputFileSearchServerToolItem.coder.json(value)
                case .outputImageGenerationServerToolItem(let value): try OpenRouter.OutputImageGenerationServerToolItem.coder.json(value)
                case .outputBrowserUseServerToolItem(let value): try OpenRouter.OutputBrowserUseServerToolItem.coder.json(value)
                case .outputBashServerToolItem(let value): try OpenRouter.OutputBashServerToolItem.coder.json(value)
                case .outputTextEditorServerToolItem(let value): try OpenRouter.OutputTextEditorServerToolItem.coder.json(value)
                case .outputApplyPatchServerToolItem(let value): try OpenRouter.OutputApplyPatchServerToolItem.coder.json(value)
                case .outputWebFetchServerToolItem(let value): try OpenRouter.OutputWebFetchServerToolItem.coder.json(value)
                case .outputToolSearchServerToolItem(let value): try OpenRouter.OutputToolSearchServerToolItem.coder.json(value)
                case .outputMemoryServerToolItem(let value): try OpenRouter.OutputMemoryServerToolItem.coder.json(value)
                case .outputArmorBlockedItem(let value): try OpenRouter.OutputArmorBlockedItem.coder.json(value)
                case .outputSearchModelsServerToolItem(let value): try OpenRouter.OutputSearchModelsServerToolItem.coder.json(value)
                case .outputFusionServerToolItem(let value): try OpenRouter.OutputFusionServerToolItem.coder.json(value)
                case .outputAdvisorServerToolItem(let value): try OpenRouter.OutputAdvisorServerToolItem.coder.json(value)
                case .outputSubagentServerToolItem(let value): try OpenRouter.OutputSubagentServerToolItem.coder.json(value)
                case .outputFilesServerToolItem(let value): try OpenRouter.OutputFilesServerToolItem.coder.json(value)
                case .outputShellServerToolItem(let value): try OpenRouter.OutputShellServerToolItem.coder.json(value)
                case .localShellCallItem(let value): try OpenRouter.LocalShellCallItem.coder.json(value)
                case .localShellCallOutputItem(let value): try OpenRouter.LocalShellCallOutputItem.coder.json(value)
                case .shellCallItem(let value): try OpenRouter.ShellCallItem.coder.json(value)
                case .shellCallOutputItem(let value): try OpenRouter.ShellCallOutputItem.coder.json(value)
                case .mcpListToolsItem(let value): try OpenRouter.McpListToolsItem.coder.json(value)
                case .mcpApprovalRequestItem(let value): try OpenRouter.McpApprovalRequestItem.coder.json(value)
                case .mcpApprovalResponseItem(let value): try OpenRouter.McpApprovalResponseItem.coder.json(value)
                case .mcpCallItem(let value): try OpenRouter.McpCallItem.coder.json(value)
                case .customToolCallItem(let value): try OpenRouter.CustomToolCallItem.coder.json(value)
                case .customToolCallOutputItem(let value): try OpenRouter.CustomToolCallOutputItem.coder.json(value)
                case .compactionTriggerItem(let value): try OpenRouter.CompactionTriggerItem.coder.json(value)
                case .compactionItem(let value): try OpenRouter.CompactionItem.coder.json(value)
                case .contextCompactionItem(let value): try OpenRouter.ContextCompactionItem.coder.json(value)
                case .itemReferenceItem(let value): try OpenRouter.ItemReferenceItem.coder.json(value)
                case .additionalToolsItem(let value): try OpenRouter.AdditionalToolsItem.coder.json(value)
                case .agentMessageItem(let value): try OpenRouter.AgentMessageItem.coder.json(value)
                case .configurationUpdateItem(let value): try OpenRouter.ConfigurationUpdateItem.coder.json(value)
                case .persistentConfigurationUpdateItem(let value): try OpenRouter.PersistentConfigurationUpdateItem.coder.json(value)
                case .reasoningDeadlineItem(let value): try OpenRouter.ReasoningDeadlineItem.coder.json(value)
                case .currentTimeReminderItem(let value): try OpenRouter.CurrentTimeReminderItem.coder.json(value)
                case .clockCallItem(let value): try OpenRouter.ClockCallItem.coder.json(value)
                case .clockCallOutputItem(let value): try OpenRouter.ClockCallOutputItem.coder.json(value)
                case .toolSearchCallItem(let value): try OpenRouter.ToolSearchCallItem.coder.json(value)
                case .toolSearchOutputItem(let value): try OpenRouter.ToolSearchOutputItem.coder.json(value)
                case .videoMetadataCallItem(let value): try OpenRouter.VideoMetadataCallItem.coder.json(value)
                case .videoMetadataCallOutputItem(let value): try OpenRouter.VideoMetadataCallOutputItem.coder.json(value)
                case .videoReadCallItem(let value): try OpenRouter.VideoReadCallItem.coder.json(value)
                case .videoReadCallOutputItem(let value): try OpenRouter.VideoReadCallOutputItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.Inputs.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let role: OpenRouter.Inputs.List.Message.Role
        public let type: OpenRouter.Inputs.List.Message.TypeValue
        public var content: OpenRouter.Inputs.List.Message.Content?
        public var phase: OpenRouter.Inputs.List.Message.Phase?
        public var status: OpenRouter.Inputs.List.Message.Status?

        public init(id: String, content: OpenRouter.Inputs.List.Message.Content? = nil, phase: OpenRouter.Inputs.List.Message.Phase? = nil, status: OpenRouter.Inputs.List.Message.Status? = nil) {
            self.id = id
            self.content = content
            self.phase = phase
            self.status = status
            self.role = .assistant
            self.type = .message
        }

        private init(
            id: String,
            role: OpenRouter.Inputs.List.Message.Role,
            type: OpenRouter.Inputs.List.Message.TypeValue,
            content: OpenRouter.Inputs.List.Message.Content?,
            phase: OpenRouter.Inputs.List.Message.Phase?,
            status: OpenRouter.Inputs.List.Message.Status?
        ) {
            self.id = id
            self.role = role
            self.type = type
            self.content = content
            self.phase = phase
            self.status = status
        }
    }
}

extension OpenRouter.Inputs.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenRouter.Inputs.List.Reasoning.TypeValue
        public var content: [OpenRouter.ReasoningTextContent]?
        public var encryptedContent: String?
        public var status: OpenRouter.Inputs.List.Reasoning.Status?
        public var summary: [OpenRouter.ReasoningSummaryText]?
        public var signature: String?
        public var format: String?

        public init(
            id: String,
            content: [OpenRouter.ReasoningTextContent]? = nil,
            encryptedContent: String? = nil,
            status: OpenRouter.Inputs.List.Reasoning.Status? = nil,
            summary: [OpenRouter.ReasoningSummaryText]? = nil,
            signature: String? = nil,
            format: String? = nil
        ) {
            self.id = id
            self.content = content
            self.encryptedContent = encryptedContent
            self.status = status
            self.summary = summary
            self.signature = signature
            self.format = format
            self.type = .reasoning
        }

        private init(
            id: String,
            type: OpenRouter.Inputs.List.Reasoning.TypeValue,
            content: [OpenRouter.ReasoningTextContent]?,
            encryptedContent: String?,
            status: OpenRouter.Inputs.List.Reasoning.Status?,
            summary: [OpenRouter.ReasoningSummaryText]?,
            signature: String?,
            format: String?
        ) {
            self.id = id
            self.type = type
            self.content = content
            self.encryptedContent = encryptedContent
            self.status = status
            self.summary = summary
            self.signature = signature
            self.format = format
        }
    }
}

extension OpenRouter.Inputs {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.Inputs.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.Inputs.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.Inputs {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case reasoningItem(OpenRouter.ReasoningItem)
        indirect case easyInputMessage(OpenRouter.EasyInputMessage)
        indirect case inputMessageItem(OpenRouter.InputMessageItem)
        indirect case functionCallItem(OpenRouter.FunctionCallItem)
        indirect case functionCallOutputItem(OpenRouter.FunctionCallOutputItem)
        indirect case applyPatchCallItem(OpenRouter.ApplyPatchCallItem)
        indirect case applyPatchCallOutputItem(OpenRouter.ApplyPatchCallOutputItem)
        indirect case message(OpenRouter.Inputs.List.Message)
        indirect case reasoning(OpenRouter.Inputs.List.Reasoning)
        indirect case outputWebSearchCallItem(OpenRouter.OutputWebSearchCallItem)
        indirect case outputFileSearchCallItem(OpenRouter.OutputFileSearchCallItem)
        indirect case outputImageGenerationCallItem(OpenRouter.OutputImageGenerationCallItem)
        indirect case outputCodeInterpreterCallItem(OpenRouter.OutputCodeInterpreterCallItem)
        indirect case outputComputerCallItem(OpenRouter.OutputComputerCallItem)
        indirect case outputDatetimeItem(OpenRouter.OutputDatetimeItem)
        indirect case outputWebSearchServerToolItem(OpenRouter.OutputWebSearchServerToolItem)
        indirect case outputCodeInterpreterServerToolItem(OpenRouter.OutputCodeInterpreterServerToolItem)
        indirect case outputFileSearchServerToolItem(OpenRouter.OutputFileSearchServerToolItem)
        indirect case outputImageGenerationServerToolItem(OpenRouter.OutputImageGenerationServerToolItem)
        indirect case outputBrowserUseServerToolItem(OpenRouter.OutputBrowserUseServerToolItem)
        indirect case outputBashServerToolItem(OpenRouter.OutputBashServerToolItem)
        indirect case outputTextEditorServerToolItem(OpenRouter.OutputTextEditorServerToolItem)
        indirect case outputApplyPatchServerToolItem(OpenRouter.OutputApplyPatchServerToolItem)
        indirect case outputWebFetchServerToolItem(OpenRouter.OutputWebFetchServerToolItem)
        indirect case outputToolSearchServerToolItem(OpenRouter.OutputToolSearchServerToolItem)
        indirect case outputMemoryServerToolItem(OpenRouter.OutputMemoryServerToolItem)
        indirect case outputArmorBlockedItem(OpenRouter.OutputArmorBlockedItem)
        indirect case outputSearchModelsServerToolItem(OpenRouter.OutputSearchModelsServerToolItem)
        indirect case outputFusionServerToolItem(OpenRouter.OutputFusionServerToolItem)
        indirect case outputAdvisorServerToolItem(OpenRouter.OutputAdvisorServerToolItem)
        indirect case outputSubagentServerToolItem(OpenRouter.OutputSubagentServerToolItem)
        indirect case outputFilesServerToolItem(OpenRouter.OutputFilesServerToolItem)
        indirect case outputShellServerToolItem(OpenRouter.OutputShellServerToolItem)
        indirect case localShellCallItem(OpenRouter.LocalShellCallItem)
        indirect case localShellCallOutputItem(OpenRouter.LocalShellCallOutputItem)
        indirect case shellCallItem(OpenRouter.ShellCallItem)
        indirect case shellCallOutputItem(OpenRouter.ShellCallOutputItem)
        indirect case mcpListToolsItem(OpenRouter.McpListToolsItem)
        indirect case mcpApprovalRequestItem(OpenRouter.McpApprovalRequestItem)
        indirect case mcpApprovalResponseItem(OpenRouter.McpApprovalResponseItem)
        indirect case mcpCallItem(OpenRouter.McpCallItem)
        indirect case customToolCallItem(OpenRouter.CustomToolCallItem)
        indirect case customToolCallOutputItem(OpenRouter.CustomToolCallOutputItem)
        indirect case compactionTriggerItem(OpenRouter.CompactionTriggerItem)
        indirect case compactionItem(OpenRouter.CompactionItem)
        indirect case contextCompactionItem(OpenRouter.ContextCompactionItem)
        indirect case itemReferenceItem(OpenRouter.ItemReferenceItem)
        indirect case additionalToolsItem(OpenRouter.AdditionalToolsItem)
        indirect case agentMessageItem(OpenRouter.AgentMessageItem)
        indirect case configurationUpdateItem(OpenRouter.ConfigurationUpdateItem)
        indirect case persistentConfigurationUpdateItem(OpenRouter.PersistentConfigurationUpdateItem)
        indirect case reasoningDeadlineItem(OpenRouter.ReasoningDeadlineItem)
        indirect case currentTimeReminderItem(OpenRouter.CurrentTimeReminderItem)
        indirect case clockCallItem(OpenRouter.ClockCallItem)
        indirect case clockCallOutputItem(OpenRouter.ClockCallOutputItem)
        indirect case toolSearchCallItem(OpenRouter.ToolSearchCallItem)
        indirect case toolSearchOutputItem(OpenRouter.ToolSearchOutputItem)
        indirect case videoMetadataCallItem(OpenRouter.VideoMetadataCallItem)
        indirect case videoMetadataCallOutputItem(OpenRouter.VideoMetadataCallOutputItem)
        indirect case videoReadCallItem(OpenRouter.VideoReadCallItem)
        indirect case videoReadCallOutputItem(OpenRouter.VideoReadCallOutputItem)
        case other(JSON)
    }
}
