public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum ReasoningDetailUnion: Hashable, Sendable, JSON.Coded {
        indirect case reasoningDetailSummary(OpenRouter.ReasoningDetailSummary)
        indirect case reasoningDetailEncrypted(OpenRouter.ReasoningDetailEncrypted)
        indirect case reasoningDetailText(OpenRouter.ReasoningDetailText)
        indirect case reasoningDetailServerToolCall(OpenRouter.ReasoningDetailServerToolCall)
        case other(JSON)
    }
}

extension OpenRouter.ReasoningDetailUnion {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("reasoning.server_tool_call") {
                    return .reasoningDetailServerToolCall(try OpenRouter.ReasoningDetailServerToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning.summary") { return .reasoningDetailSummary(try OpenRouter.ReasoningDetailSummary.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning.encrypted") { return .reasoningDetailEncrypted(try OpenRouter.ReasoningDetailEncrypted.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning.text") { return .reasoningDetailText(try OpenRouter.ReasoningDetailText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reasoningDetailSummary(let value): try OpenRouter.ReasoningDetailSummary.coder.json(value)
                case .reasoningDetailEncrypted(let value): try OpenRouter.ReasoningDetailEncrypted.coder.json(value)
                case .reasoningDetailText(let value): try OpenRouter.ReasoningDetailText.coder.json(value)
                case .reasoningDetailServerToolCall(let value): try OpenRouter.ReasoningDetailServerToolCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
