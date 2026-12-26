public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum StopServerToolsWhenCondition: Hashable, Sendable, JSON.Coded {
        indirect case stopServerToolsWhenStepCountIs(OpenRouter.StopServerToolsWhenStepCountIs)
        indirect case stopServerToolsWhenHasToolCall(OpenRouter.StopServerToolsWhenHasToolCall)
        indirect case stopServerToolsWhenMaxTokensUsed(OpenRouter.StopServerToolsWhenMaxTokensUsed)
        indirect case stopServerToolsWhenMaxCost(OpenRouter.StopServerToolsWhenMaxCost)
        indirect case stopServerToolsWhenFinishReasonIs(OpenRouter.StopServerToolsWhenFinishReasonIs)
        case other(JSON)
    }
}

extension OpenRouter.StopServerToolsWhenCondition {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("step_count_is") { return .stopServerToolsWhenStepCountIs(try OpenRouter.StopServerToolsWhenStepCountIs.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("has_tool_call") { return .stopServerToolsWhenHasToolCall(try OpenRouter.StopServerToolsWhenHasToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("max_tokens_used") { return .stopServerToolsWhenMaxTokensUsed(try OpenRouter.StopServerToolsWhenMaxTokensUsed.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("max_cost") { return .stopServerToolsWhenMaxCost(try OpenRouter.StopServerToolsWhenMaxCost.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("finish_reason_is") { return .stopServerToolsWhenFinishReasonIs(try OpenRouter.StopServerToolsWhenFinishReasonIs.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stopServerToolsWhenStepCountIs(let value): try OpenRouter.StopServerToolsWhenStepCountIs.coder.json(value)
                case .stopServerToolsWhenHasToolCall(let value): try OpenRouter.StopServerToolsWhenHasToolCall.coder.json(value)
                case .stopServerToolsWhenMaxTokensUsed(let value): try OpenRouter.StopServerToolsWhenMaxTokensUsed.coder.json(value)
                case .stopServerToolsWhenMaxCost(let value): try OpenRouter.StopServerToolsWhenMaxCost.coder.json(value)
                case .stopServerToolsWhenFinishReasonIs(let value): try OpenRouter.StopServerToolsWhenFinishReasonIs.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
