public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    public enum StreamEvents: Hashable, Sendable, JSON.Coded {
        indirect case openResponsesCreatedEvent(OpenRouter.OpenResponsesCreatedEvent)
        indirect case openResponsesInProgressEvent(OpenRouter.OpenResponsesInProgressEvent)
        indirect case streamEventsResponseCompleted(OpenRouter.StreamEventsResponseCompleted)
        indirect case streamEventsResponseIncomplete(OpenRouter.StreamEventsResponseIncomplete)
        indirect case streamEventsResponseFailed(OpenRouter.StreamEventsResponseFailed)
        indirect case errorEvent(OpenRouter.ErrorEvent)
        indirect case streamEventsResponseOutputItemAdded(OpenRouter.StreamEventsResponseOutputItemAdded)
        indirect case streamEventsResponseOutputItemDone(OpenRouter.StreamEventsResponseOutputItemDone)
        indirect case contentPartAddedEvent(OpenRouter.ContentPartAddedEvent)
        indirect case contentPartDoneEvent(OpenRouter.ContentPartDoneEvent)
        indirect case textDeltaEvent(OpenRouter.TextDeltaEvent)
        indirect case textDoneEvent(OpenRouter.TextDoneEvent)
        indirect case refusalDeltaEvent(OpenRouter.RefusalDeltaEvent)
        indirect case refusalDoneEvent(OpenRouter.RefusalDoneEvent)
        indirect case annotationAddedEvent(OpenRouter.AnnotationAddedEvent)
        indirect case functionCallArgsDeltaEvent(OpenRouter.FunctionCallArgsDeltaEvent)
        indirect case functionCallArgsDoneEvent(OpenRouter.FunctionCallArgsDoneEvent)
        indirect case reasoningDeltaEvent(OpenRouter.ReasoningDeltaEvent)
        indirect case reasoningDoneEvent(OpenRouter.ReasoningDoneEvent)
        indirect case reasoningSummaryPartAddedEvent(OpenRouter.ReasoningSummaryPartAddedEvent)
        indirect case reasoningSummaryPartDoneEvent(OpenRouter.ReasoningSummaryPartDoneEvent)
        indirect case reasoningSummaryTextDeltaEvent(OpenRouter.ReasoningSummaryTextDeltaEvent)
        indirect case reasoningSummaryTextDoneEvent(OpenRouter.ReasoningSummaryTextDoneEvent)
        indirect case imageGenCallInProgressEvent(OpenRouter.ImageGenCallInProgressEvent)
        indirect case imageGenCallGeneratingEvent(OpenRouter.ImageGenCallGeneratingEvent)
        indirect case imageGenCallPartialImageEvent(OpenRouter.ImageGenCallPartialImageEvent)
        indirect case imageGenCallCompletedEvent(OpenRouter.ImageGenCallCompletedEvent)
        indirect case codeInterpreterCallInProgressEvent(OpenRouter.CodeInterpreterCallInProgressEvent)
        indirect case codeInterpreterCallInterpretingEvent(OpenRouter.CodeInterpreterCallInterpretingEvent)
        indirect case codeInterpreterCallCompletedEvent(OpenRouter.CodeInterpreterCallCompletedEvent)
        indirect case codeInterpreterCallCodeDeltaEvent(OpenRouter.CodeInterpreterCallCodeDeltaEvent)
        indirect case codeInterpreterCallCodeDoneEvent(OpenRouter.CodeInterpreterCallCodeDoneEvent)
        indirect case webSearchCallInProgressEvent(OpenRouter.WebSearchCallInProgressEvent)
        indirect case webSearchCallSearchingEvent(OpenRouter.WebSearchCallSearchingEvent)
        indirect case webSearchCallCompletedEvent(OpenRouter.WebSearchCallCompletedEvent)
        indirect case customToolCallInputDeltaEvent(OpenRouter.CustomToolCallInputDeltaEvent)
        indirect case customToolCallInputDoneEvent(OpenRouter.CustomToolCallInputDoneEvent)
        indirect case applyPatchCallOperationDiffDeltaEvent(OpenRouter.ApplyPatchCallOperationDiffDeltaEvent)
        indirect case applyPatchCallOperationDiffDoneEvent(OpenRouter.ApplyPatchCallOperationDiffDoneEvent)
        indirect case fusionCallInProgressEvent(OpenRouter.FusionCallInProgressEvent)
        indirect case fusionCallPanelAddedEvent(OpenRouter.FusionCallPanelAddedEvent)
        indirect case fusionCallPanelDeltaEvent(OpenRouter.FusionCallPanelDeltaEvent)
        indirect case fusionCallPanelReasoningDeltaEvent(OpenRouter.FusionCallPanelReasoningDeltaEvent)
        indirect case fusionCallPanelCompletedEvent(OpenRouter.FusionCallPanelCompletedEvent)
        indirect case fusionCallPanelFailedEvent(OpenRouter.FusionCallPanelFailedEvent)
        indirect case fusionCallAnalysisInProgressEvent(OpenRouter.FusionCallAnalysisInProgressEvent)
        indirect case fusionCallAnalysisCompletedEvent(OpenRouter.FusionCallAnalysisCompletedEvent)
        indirect case fusionCallCompletedEvent(OpenRouter.FusionCallCompletedEvent)
        indirect case mcpListToolsInProgressEvent(OpenRouter.McpListToolsInProgressEvent)
        indirect case mcpListToolsCompletedEvent(OpenRouter.McpListToolsCompletedEvent)
        indirect case mcpListToolsFailedEvent(OpenRouter.McpListToolsFailedEvent)
        indirect case mcpCallInProgressEvent(OpenRouter.McpCallInProgressEvent)
        indirect case mcpCallArgumentsDeltaEvent(OpenRouter.McpCallArgumentsDeltaEvent)
        indirect case mcpCallArgumentsDoneEvent(OpenRouter.McpCallArgumentsDoneEvent)
        indirect case mcpCallCompletedEvent(OpenRouter.McpCallCompletedEvent)
        indirect case mcpCallFailedEvent(OpenRouter.McpCallFailedEvent)
        indirect case debugEvent(OpenRouter.DebugEvent)
        case other(JSON)
    }
}

extension OpenRouter.StreamEvents {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("response.output_text.delta") { return .textDeltaEvent(try OpenRouter.TextDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.output_text.done") { return .textDoneEvent(try OpenRouter.TextDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.output_text.annotation.added") { return .annotationAddedEvent(try OpenRouter.AnnotationAddedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.content_part.added") { return .contentPartAddedEvent(try OpenRouter.ContentPartAddedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.content_part.done") { return .contentPartDoneEvent(try OpenRouter.ContentPartDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.refusal.delta") { return .refusalDeltaEvent(try OpenRouter.RefusalDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.refusal.done") { return .refusalDoneEvent(try OpenRouter.RefusalDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.function_call_arguments.done") {
                    return .functionCallArgsDoneEvent(try OpenRouter.FunctionCallArgsDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_text.delta") { return .reasoningDeltaEvent(try OpenRouter.ReasoningDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.reasoning_text.done") { return .reasoningDoneEvent(try OpenRouter.ReasoningDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.reasoning_summary_part.added") {
                    return .reasoningSummaryPartAddedEvent(try OpenRouter.ReasoningSummaryPartAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_part.done") {
                    return .reasoningSummaryPartDoneEvent(try OpenRouter.ReasoningSummaryPartDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_text.delta") {
                    return .reasoningSummaryTextDeltaEvent(try OpenRouter.ReasoningSummaryTextDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_text.done") {
                    return .reasoningSummaryTextDoneEvent(try OpenRouter.ReasoningSummaryTextDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.partial_image") {
                    return .imageGenCallPartialImageEvent(try OpenRouter.ImageGenCallPartialImageEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.fusion_call.panel.delta") { return .fusionCallPanelDeltaEvent(try OpenRouter.FusionCallPanelDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.fusion_call.panel.reasoning.delta") {
                    return .fusionCallPanelReasoningDeltaEvent(try OpenRouter.FusionCallPanelReasoningDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.fusion_call.panel.completed") {
                    return .fusionCallPanelCompletedEvent(try OpenRouter.FusionCallPanelCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.fusion_call.panel.failed") {
                    return .fusionCallPanelFailedEvent(try OpenRouter.FusionCallPanelFailedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.fusion_call.analysis.in_progress") {
                    return .fusionCallAnalysisInProgressEvent(try OpenRouter.FusionCallAnalysisInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.function_call_arguments.delta") {
                    return .functionCallArgsDeltaEvent(try OpenRouter.FunctionCallArgsDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call_code.delta") {
                    return .codeInterpreterCallCodeDeltaEvent(try OpenRouter.CodeInterpreterCallCodeDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call_code.done") {
                    return .codeInterpreterCallCodeDoneEvent(try OpenRouter.CodeInterpreterCallCodeDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.custom_tool_call_input.delta") {
                    return .customToolCallInputDeltaEvent(try OpenRouter.CustomToolCallInputDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.custom_tool_call_input.done") {
                    return .customToolCallInputDoneEvent(try OpenRouter.CustomToolCallInputDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.apply_patch_call_operation_diff.delta") {
                    return .applyPatchCallOperationDiffDeltaEvent(try OpenRouter.ApplyPatchCallOperationDiffDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.apply_patch_call_operation_diff.done") {
                    return .applyPatchCallOperationDiffDoneEvent(try OpenRouter.ApplyPatchCallOperationDiffDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.fusion_call.panel.added") { return .fusionCallPanelAddedEvent(try OpenRouter.FusionCallPanelAddedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.fusion_call.analysis.completed") {
                    return .fusionCallAnalysisCompletedEvent(try OpenRouter.FusionCallAnalysisCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call_arguments.delta") {
                    return .mcpCallArgumentsDeltaEvent(try OpenRouter.McpCallArgumentsDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call_arguments.done") { return .mcpCallArgumentsDoneEvent(try OpenRouter.McpCallArgumentsDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.output_item.added") {
                    return .streamEventsResponseOutputItemAdded(try OpenRouter.StreamEventsResponseOutputItemAdded.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_item.done") {
                    return .streamEventsResponseOutputItemDone(try OpenRouter.StreamEventsResponseOutputItemDone.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.in_progress") {
                    return .imageGenCallInProgressEvent(try OpenRouter.ImageGenCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.generating") {
                    return .imageGenCallGeneratingEvent(try OpenRouter.ImageGenCallGeneratingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.completed") {
                    return .imageGenCallCompletedEvent(try OpenRouter.ImageGenCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.in_progress") {
                    return .codeInterpreterCallInProgressEvent(try OpenRouter.CodeInterpreterCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.interpreting") {
                    return .codeInterpreterCallInterpretingEvent(try OpenRouter.CodeInterpreterCallInterpretingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.completed") {
                    return .codeInterpreterCallCompletedEvent(try OpenRouter.CodeInterpreterCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.in_progress") {
                    return .webSearchCallInProgressEvent(try OpenRouter.WebSearchCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.searching") {
                    return .webSearchCallSearchingEvent(try OpenRouter.WebSearchCallSearchingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.completed") {
                    return .webSearchCallCompletedEvent(try OpenRouter.WebSearchCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.fusion_call.in_progress") { return .fusionCallInProgressEvent(try OpenRouter.FusionCallInProgressEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.fusion_call.completed") { return .fusionCallCompletedEvent(try OpenRouter.FusionCallCompletedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.in_progress") {
                    return .mcpListToolsInProgressEvent(try OpenRouter.McpListToolsInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.completed") {
                    return .mcpListToolsCompletedEvent(try OpenRouter.McpListToolsCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.failed") { return .mcpListToolsFailedEvent(try OpenRouter.McpListToolsFailedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.mcp_call.in_progress") { return .mcpCallInProgressEvent(try OpenRouter.McpCallInProgressEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.mcp_call.completed") { return .mcpCallCompletedEvent(try OpenRouter.McpCallCompletedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.mcp_call.failed") { return .mcpCallFailedEvent(try OpenRouter.McpCallFailedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.created") { return .openResponsesCreatedEvent(try OpenRouter.OpenResponsesCreatedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.in_progress") { return .openResponsesInProgressEvent(try OpenRouter.OpenResponsesInProgressEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.completed") { return .streamEventsResponseCompleted(try OpenRouter.StreamEventsResponseCompleted.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.incomplete") { return .streamEventsResponseIncomplete(try OpenRouter.StreamEventsResponseIncomplete.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.failed") { return .streamEventsResponseFailed(try OpenRouter.StreamEventsResponseFailed.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error") { return .errorEvent(try OpenRouter.ErrorEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.debug") { return .debugEvent(try OpenRouter.DebugEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openResponsesCreatedEvent(let value): try OpenRouter.OpenResponsesCreatedEvent.coder.json(value)
                case .openResponsesInProgressEvent(let value): try OpenRouter.OpenResponsesInProgressEvent.coder.json(value)
                case .streamEventsResponseCompleted(let value): try OpenRouter.StreamEventsResponseCompleted.coder.json(value)
                case .streamEventsResponseIncomplete(let value): try OpenRouter.StreamEventsResponseIncomplete.coder.json(value)
                case .streamEventsResponseFailed(let value): try OpenRouter.StreamEventsResponseFailed.coder.json(value)
                case .errorEvent(let value): try OpenRouter.ErrorEvent.coder.json(value)
                case .streamEventsResponseOutputItemAdded(let value): try OpenRouter.StreamEventsResponseOutputItemAdded.coder.json(value)
                case .streamEventsResponseOutputItemDone(let value): try OpenRouter.StreamEventsResponseOutputItemDone.coder.json(value)
                case .contentPartAddedEvent(let value): try OpenRouter.ContentPartAddedEvent.coder.json(value)
                case .contentPartDoneEvent(let value): try OpenRouter.ContentPartDoneEvent.coder.json(value)
                case .textDeltaEvent(let value): try OpenRouter.TextDeltaEvent.coder.json(value)
                case .textDoneEvent(let value): try OpenRouter.TextDoneEvent.coder.json(value)
                case .refusalDeltaEvent(let value): try OpenRouter.RefusalDeltaEvent.coder.json(value)
                case .refusalDoneEvent(let value): try OpenRouter.RefusalDoneEvent.coder.json(value)
                case .annotationAddedEvent(let value): try OpenRouter.AnnotationAddedEvent.coder.json(value)
                case .functionCallArgsDeltaEvent(let value): try OpenRouter.FunctionCallArgsDeltaEvent.coder.json(value)
                case .functionCallArgsDoneEvent(let value): try OpenRouter.FunctionCallArgsDoneEvent.coder.json(value)
                case .reasoningDeltaEvent(let value): try OpenRouter.ReasoningDeltaEvent.coder.json(value)
                case .reasoningDoneEvent(let value): try OpenRouter.ReasoningDoneEvent.coder.json(value)
                case .reasoningSummaryPartAddedEvent(let value): try OpenRouter.ReasoningSummaryPartAddedEvent.coder.json(value)
                case .reasoningSummaryPartDoneEvent(let value): try OpenRouter.ReasoningSummaryPartDoneEvent.coder.json(value)
                case .reasoningSummaryTextDeltaEvent(let value): try OpenRouter.ReasoningSummaryTextDeltaEvent.coder.json(value)
                case .reasoningSummaryTextDoneEvent(let value): try OpenRouter.ReasoningSummaryTextDoneEvent.coder.json(value)
                case .imageGenCallInProgressEvent(let value): try OpenRouter.ImageGenCallInProgressEvent.coder.json(value)
                case .imageGenCallGeneratingEvent(let value): try OpenRouter.ImageGenCallGeneratingEvent.coder.json(value)
                case .imageGenCallPartialImageEvent(let value): try OpenRouter.ImageGenCallPartialImageEvent.coder.json(value)
                case .imageGenCallCompletedEvent(let value): try OpenRouter.ImageGenCallCompletedEvent.coder.json(value)
                case .codeInterpreterCallInProgressEvent(let value): try OpenRouter.CodeInterpreterCallInProgressEvent.coder.json(value)
                case .codeInterpreterCallInterpretingEvent(let value): try OpenRouter.CodeInterpreterCallInterpretingEvent.coder.json(value)
                case .codeInterpreterCallCompletedEvent(let value): try OpenRouter.CodeInterpreterCallCompletedEvent.coder.json(value)
                case .codeInterpreterCallCodeDeltaEvent(let value): try OpenRouter.CodeInterpreterCallCodeDeltaEvent.coder.json(value)
                case .codeInterpreterCallCodeDoneEvent(let value): try OpenRouter.CodeInterpreterCallCodeDoneEvent.coder.json(value)
                case .webSearchCallInProgressEvent(let value): try OpenRouter.WebSearchCallInProgressEvent.coder.json(value)
                case .webSearchCallSearchingEvent(let value): try OpenRouter.WebSearchCallSearchingEvent.coder.json(value)
                case .webSearchCallCompletedEvent(let value): try OpenRouter.WebSearchCallCompletedEvent.coder.json(value)
                case .customToolCallInputDeltaEvent(let value): try OpenRouter.CustomToolCallInputDeltaEvent.coder.json(value)
                case .customToolCallInputDoneEvent(let value): try OpenRouter.CustomToolCallInputDoneEvent.coder.json(value)
                case .applyPatchCallOperationDiffDeltaEvent(let value): try OpenRouter.ApplyPatchCallOperationDiffDeltaEvent.coder.json(value)
                case .applyPatchCallOperationDiffDoneEvent(let value): try OpenRouter.ApplyPatchCallOperationDiffDoneEvent.coder.json(value)
                case .fusionCallInProgressEvent(let value): try OpenRouter.FusionCallInProgressEvent.coder.json(value)
                case .fusionCallPanelAddedEvent(let value): try OpenRouter.FusionCallPanelAddedEvent.coder.json(value)
                case .fusionCallPanelDeltaEvent(let value): try OpenRouter.FusionCallPanelDeltaEvent.coder.json(value)
                case .fusionCallPanelReasoningDeltaEvent(let value): try OpenRouter.FusionCallPanelReasoningDeltaEvent.coder.json(value)
                case .fusionCallPanelCompletedEvent(let value): try OpenRouter.FusionCallPanelCompletedEvent.coder.json(value)
                case .fusionCallPanelFailedEvent(let value): try OpenRouter.FusionCallPanelFailedEvent.coder.json(value)
                case .fusionCallAnalysisInProgressEvent(let value): try OpenRouter.FusionCallAnalysisInProgressEvent.coder.json(value)
                case .fusionCallAnalysisCompletedEvent(let value): try OpenRouter.FusionCallAnalysisCompletedEvent.coder.json(value)
                case .fusionCallCompletedEvent(let value): try OpenRouter.FusionCallCompletedEvent.coder.json(value)
                case .mcpListToolsInProgressEvent(let value): try OpenRouter.McpListToolsInProgressEvent.coder.json(value)
                case .mcpListToolsCompletedEvent(let value): try OpenRouter.McpListToolsCompletedEvent.coder.json(value)
                case .mcpListToolsFailedEvent(let value): try OpenRouter.McpListToolsFailedEvent.coder.json(value)
                case .mcpCallInProgressEvent(let value): try OpenRouter.McpCallInProgressEvent.coder.json(value)
                case .mcpCallArgumentsDeltaEvent(let value): try OpenRouter.McpCallArgumentsDeltaEvent.coder.json(value)
                case .mcpCallArgumentsDoneEvent(let value): try OpenRouter.McpCallArgumentsDoneEvent.coder.json(value)
                case .mcpCallCompletedEvent(let value): try OpenRouter.McpCallCompletedEvent.coder.json(value)
                case .mcpCallFailedEvent(let value): try OpenRouter.McpCallFailedEvent.coder.json(value)
                case .debugEvent(let value): try OpenRouter.DebugEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
