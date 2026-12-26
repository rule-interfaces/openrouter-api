public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    public enum AlignmentRejected: Hashable, Sendable, JSON.Coded {
        indirect case alignmentChatRejected(OpenRouter.AlignmentChatRejected)
        indirect case list([OpenRouter.AlignmentRejected.List])
        case other(JSON)
    }
}

extension OpenRouter.AlignmentRejected.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message") && json["role"] == .string("assistant") { return .outputMessage(try OpenRouter.OutputMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_call") && json["execution"] == .string("client") {
                    return .outputItemToolSearchCall(try OpenRouter.OutputItemToolSearchCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call") { return .outputItemApplyPatchCall(try OpenRouter.OutputItemApplyPatchCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_call") { return .outputItemMcpCall(try OpenRouter.OutputItemMcpCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_request") { return .outputItemMcpApprovalRequest(try OpenRouter.OutputItemMcpApprovalRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .outputItemFunctionCall(try OpenRouter.OutputItemFunctionCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") { return .outputItemCustomToolCall(try OpenRouter.OutputItemCustomToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search_call") { return .outputItemFileSearchCall(try OpenRouter.OutputItemFileSearchCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_deadline") { return .reasoningDeadlineItem(try OpenRouter.ReasoningDeadlineItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call_output") { return .clockCallOutputItem(try OpenRouter.ClockCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .outputItemMcpListTools(try OpenRouter.OutputItemMcpListTools.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning") { return .outputItemReasoning(try OpenRouter.OutputItemReasoning.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_call") { return .outputItemWebSearchCall(try OpenRouter.OutputItemWebSearchCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation_call") { return .outputItemImageGenerationCall(try OpenRouter.OutputItemImageGenerationCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter_call") { return .outputItemCodeInterpreterCall(try OpenRouter.OutputItemCodeInterpreterCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .outputItemCompaction(try OpenRouter.OutputItemCompaction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("current_time_reminder") { return .currentTimeReminderItem(try OpenRouter.CurrentTimeReminderItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call") { return .clockCallItem(try OpenRouter.ClockCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video_metadata_call") { return .outputItemVideoMetadataCall(try OpenRouter.OutputItemVideoMetadataCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video_read_call") { return .outputItemVideoReadCall(try OpenRouter.OutputItemVideoReadCall.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .outputMessage(let value): try OpenRouter.OutputMessage.coder.json(value)
                case .outputItemReasoning(let value): try OpenRouter.OutputItemReasoning.coder.json(value)
                case .outputItemFunctionCall(let value): try OpenRouter.OutputItemFunctionCall.coder.json(value)
                case .outputItemCustomToolCall(let value): try OpenRouter.OutputItemCustomToolCall.coder.json(value)
                case .outputItemWebSearchCall(let value): try OpenRouter.OutputItemWebSearchCall.coder.json(value)
                case .outputItemFileSearchCall(let value): try OpenRouter.OutputItemFileSearchCall.coder.json(value)
                case .outputItemImageGenerationCall(let value): try OpenRouter.OutputItemImageGenerationCall.coder.json(value)
                case .outputItemApplyPatchCall(let value): try OpenRouter.OutputItemApplyPatchCall.coder.json(value)
                case .outputItemCodeInterpreterCall(let value): try OpenRouter.OutputItemCodeInterpreterCall.coder.json(value)
                case .outputItemCompaction(let value): try OpenRouter.OutputItemCompaction.coder.json(value)
                case .reasoningDeadlineItem(let value): try OpenRouter.ReasoningDeadlineItem.coder.json(value)
                case .currentTimeReminderItem(let value): try OpenRouter.CurrentTimeReminderItem.coder.json(value)
                case .clockCallItem(let value): try OpenRouter.ClockCallItem.coder.json(value)
                case .clockCallOutputItem(let value): try OpenRouter.ClockCallOutputItem.coder.json(value)
                case .outputItemMcpListTools(let value): try OpenRouter.OutputItemMcpListTools.coder.json(value)
                case .outputItemMcpCall(let value): try OpenRouter.OutputItemMcpCall.coder.json(value)
                case .outputItemMcpApprovalRequest(let value): try OpenRouter.OutputItemMcpApprovalRequest.coder.json(value)
                case .outputItemToolSearchCall(let value): try OpenRouter.OutputItemToolSearchCall.coder.json(value)
                case .outputItemVideoMetadataCall(let value): try OpenRouter.OutputItemVideoMetadataCall.coder.json(value)
                case .outputItemVideoReadCall(let value): try OpenRouter.OutputItemVideoReadCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AlignmentRejected {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("assistant") { return .alignmentChatRejected(try OpenRouter.AlignmentChatRejected.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.AlignmentRejected.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .alignmentChatRejected(let value): try OpenRouter.AlignmentChatRejected.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.AlignmentRejected.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AlignmentRejected {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case outputMessage(OpenRouter.OutputMessage)
        indirect case outputItemReasoning(OpenRouter.OutputItemReasoning)
        indirect case outputItemFunctionCall(OpenRouter.OutputItemFunctionCall)
        indirect case outputItemCustomToolCall(OpenRouter.OutputItemCustomToolCall)
        indirect case outputItemWebSearchCall(OpenRouter.OutputItemWebSearchCall)
        indirect case outputItemFileSearchCall(OpenRouter.OutputItemFileSearchCall)
        indirect case outputItemImageGenerationCall(OpenRouter.OutputItemImageGenerationCall)
        indirect case outputItemApplyPatchCall(OpenRouter.OutputItemApplyPatchCall)
        indirect case outputItemCodeInterpreterCall(OpenRouter.OutputItemCodeInterpreterCall)
        indirect case outputItemCompaction(OpenRouter.OutputItemCompaction)
        indirect case reasoningDeadlineItem(OpenRouter.ReasoningDeadlineItem)
        indirect case currentTimeReminderItem(OpenRouter.CurrentTimeReminderItem)
        indirect case clockCallItem(OpenRouter.ClockCallItem)
        indirect case clockCallOutputItem(OpenRouter.ClockCallOutputItem)
        indirect case outputItemMcpListTools(OpenRouter.OutputItemMcpListTools)
        indirect case outputItemMcpCall(OpenRouter.OutputItemMcpCall)
        indirect case outputItemMcpApprovalRequest(OpenRouter.OutputItemMcpApprovalRequest)
        indirect case outputItemToolSearchCall(OpenRouter.OutputItemToolSearchCall)
        indirect case outputItemVideoMetadataCall(OpenRouter.OutputItemVideoMetadataCall)
        indirect case outputItemVideoReadCall(OpenRouter.OutputItemVideoReadCall)
        case other(JSON)
    }
}
