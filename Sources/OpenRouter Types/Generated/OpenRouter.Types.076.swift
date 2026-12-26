public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    public enum OutputItems: Hashable, Sendable, JSON.Coded {
        indirect case outputMessageItem(OpenRouter.OutputMessageItem)
        indirect case outputReasoningItem(OpenRouter.OutputReasoningItem)
        indirect case outputFunctionCallItem(OpenRouter.OutputFunctionCallItem)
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
        indirect case outputApplyPatchCallItem(OpenRouter.OutputApplyPatchCallItem)
        indirect case outputCompactionItem(OpenRouter.OutputCompactionItem)
        indirect case reasoningDeadlineItem(OpenRouter.ReasoningDeadlineItem)
        indirect case currentTimeReminderItem(OpenRouter.CurrentTimeReminderItem)
        indirect case clockCallItem(OpenRouter.ClockCallItem)
        indirect case clockCallOutputItem(OpenRouter.ClockCallOutputItem)
        indirect case outputShellCallItem(OpenRouter.OutputShellCallItem)
        indirect case outputShellCallOutputItem(OpenRouter.OutputShellCallOutputItem)
        indirect case outputShellServerToolItem(OpenRouter.OutputShellServerToolItem)
        indirect case outputWebFetchServerToolItem(OpenRouter.OutputWebFetchServerToolItem)
        indirect case outputToolSearchServerToolItem(OpenRouter.OutputToolSearchServerToolItem)
        indirect case outputMemoryServerToolItem(OpenRouter.OutputMemoryServerToolItem)
        indirect case mcpListToolsItem(OpenRouter.McpListToolsItem)
        indirect case mcpCallItem(OpenRouter.McpCallItem)
        indirect case mcpApprovalRequestItem(OpenRouter.McpApprovalRequestItem)
        indirect case outputSearchModelsServerToolItem(OpenRouter.OutputSearchModelsServerToolItem)
        indirect case outputFusionServerToolItem(OpenRouter.OutputFusionServerToolItem)
        indirect case outputAdvisorServerToolItem(OpenRouter.OutputAdvisorServerToolItem)
        indirect case outputSubagentServerToolItem(OpenRouter.OutputSubagentServerToolItem)
        indirect case outputFilesServerToolItem(OpenRouter.OutputFilesServerToolItem)
        indirect case outputCustomToolCallItem(OpenRouter.OutputCustomToolCallItem)
        indirect case outputToolSearchCallItem(OpenRouter.OutputToolSearchCallItem)
        indirect case outputArmorBlockedItem(OpenRouter.OutputArmorBlockedItem)
        indirect case outputItemVideoMetadataCall(OpenRouter.OutputItemVideoMetadataCall)
        indirect case outputItemVideoReadCall(OpenRouter.OutputItemVideoReadCall)
        case other(JSON)
    }
}

extension OpenRouter.OutputItems {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("openrouter:armor_blocked") && json["status"] == .string("completed") {
                    return .outputArmorBlockedItem(try OpenRouter.OutputArmorBlockedItem.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("message") && json["role"] == .string("assistant") { return .outputMessageItem(try OpenRouter.OutputMessageItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_call") && json["execution"] == .string("client") {
                    return .outputToolSearchCallItem(try OpenRouter.OutputToolSearchCallItem.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call") { return .outputApplyPatchCallItem(try OpenRouter.OutputApplyPatchCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call_output") { return .outputShellCallOutputItem(try OpenRouter.OutputShellCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_call") { return .mcpCallItem(try OpenRouter.McpCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_request") { return .mcpApprovalRequestItem(try OpenRouter.McpApprovalRequestItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .outputFunctionCallItem(try OpenRouter.OutputFunctionCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search_call") { return .outputFileSearchCallItem(try OpenRouter.OutputFileSearchCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_call") { return .outputComputerCallItem(try OpenRouter.OutputComputerCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:datetime") { return .outputDatetimeItem(try OpenRouter.OutputDatetimeItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_deadline") { return .reasoningDeadlineItem(try OpenRouter.ReasoningDeadlineItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call_output") { return .clockCallOutputItem(try OpenRouter.ClockCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call") { return .outputShellCallItem(try OpenRouter.OutputShellCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .mcpListToolsItem(try OpenRouter.McpListToolsItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") { return .outputCustomToolCallItem(try OpenRouter.OutputCustomToolCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning") { return .outputReasoningItem(try OpenRouter.OutputReasoningItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_call") { return .outputWebSearchCallItem(try OpenRouter.OutputWebSearchCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation_call") { return .outputImageGenerationCallItem(try OpenRouter.OutputImageGenerationCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter_call") { return .outputCodeInterpreterCallItem(try OpenRouter.OutputCodeInterpreterCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .outputCompactionItem(try OpenRouter.OutputCompactionItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("current_time_reminder") { return .currentTimeReminderItem(try OpenRouter.CurrentTimeReminderItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call") { return .clockCallItem(try OpenRouter.ClockCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video_metadata_call") { return .outputItemVideoMetadataCall(try OpenRouter.OutputItemVideoMetadataCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video_read_call") { return .outputItemVideoReadCall(try OpenRouter.OutputItemVideoReadCall.coder.parse(json: json)) }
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
                if json.isObject && json["type"] == .string("openrouter:shell") { return .outputShellServerToolItem(try OpenRouter.OutputShellServerToolItem.coder.parse(json: json)) }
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
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .outputMessageItem(let value): try OpenRouter.OutputMessageItem.coder.json(value)
                case .outputReasoningItem(let value): try OpenRouter.OutputReasoningItem.coder.json(value)
                case .outputFunctionCallItem(let value): try OpenRouter.OutputFunctionCallItem.coder.json(value)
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
                case .outputApplyPatchCallItem(let value): try OpenRouter.OutputApplyPatchCallItem.coder.json(value)
                case .outputCompactionItem(let value): try OpenRouter.OutputCompactionItem.coder.json(value)
                case .reasoningDeadlineItem(let value): try OpenRouter.ReasoningDeadlineItem.coder.json(value)
                case .currentTimeReminderItem(let value): try OpenRouter.CurrentTimeReminderItem.coder.json(value)
                case .clockCallItem(let value): try OpenRouter.ClockCallItem.coder.json(value)
                case .clockCallOutputItem(let value): try OpenRouter.ClockCallOutputItem.coder.json(value)
                case .outputShellCallItem(let value): try OpenRouter.OutputShellCallItem.coder.json(value)
                case .outputShellCallOutputItem(let value): try OpenRouter.OutputShellCallOutputItem.coder.json(value)
                case .outputShellServerToolItem(let value): try OpenRouter.OutputShellServerToolItem.coder.json(value)
                case .outputWebFetchServerToolItem(let value): try OpenRouter.OutputWebFetchServerToolItem.coder.json(value)
                case .outputToolSearchServerToolItem(let value): try OpenRouter.OutputToolSearchServerToolItem.coder.json(value)
                case .outputMemoryServerToolItem(let value): try OpenRouter.OutputMemoryServerToolItem.coder.json(value)
                case .mcpListToolsItem(let value): try OpenRouter.McpListToolsItem.coder.json(value)
                case .mcpCallItem(let value): try OpenRouter.McpCallItem.coder.json(value)
                case .mcpApprovalRequestItem(let value): try OpenRouter.McpApprovalRequestItem.coder.json(value)
                case .outputSearchModelsServerToolItem(let value): try OpenRouter.OutputSearchModelsServerToolItem.coder.json(value)
                case .outputFusionServerToolItem(let value): try OpenRouter.OutputFusionServerToolItem.coder.json(value)
                case .outputAdvisorServerToolItem(let value): try OpenRouter.OutputAdvisorServerToolItem.coder.json(value)
                case .outputSubagentServerToolItem(let value): try OpenRouter.OutputSubagentServerToolItem.coder.json(value)
                case .outputFilesServerToolItem(let value): try OpenRouter.OutputFilesServerToolItem.coder.json(value)
                case .outputCustomToolCallItem(let value): try OpenRouter.OutputCustomToolCallItem.coder.json(value)
                case .outputToolSearchCallItem(let value): try OpenRouter.OutputToolSearchCallItem.coder.json(value)
                case .outputArmorBlockedItem(let value): try OpenRouter.OutputArmorBlockedItem.coder.json(value)
                case .outputItemVideoMetadataCall(let value): try OpenRouter.OutputItemVideoMetadataCall.coder.json(value)
                case .outputItemVideoReadCall(let value): try OpenRouter.OutputItemVideoReadCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
