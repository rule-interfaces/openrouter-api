public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    public enum AnthropicUsageIteration: Hashable, Sendable, JSON.Coded {
        indirect case anthropicCompactionUsageIteration(OpenRouter.AnthropicCompactionUsageIteration)
        indirect case anthropicMessageUsageIteration(OpenRouter.AnthropicMessageUsageIteration)
        indirect case anthropicAdvisorMessageUsageIteration(OpenRouter.AnthropicAdvisorMessageUsageIteration)
        indirect case anthropicUnknownUsageIteration(OpenRouter.AnthropicUnknownUsageIteration)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicUsageIteration {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("advisor_message") {
                    return .anthropicAdvisorMessageUsageIteration(try OpenRouter.AnthropicAdvisorMessageUsageIteration.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("compaction") { return .anthropicCompactionUsageIteration(try OpenRouter.AnthropicCompactionUsageIteration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("message") { return .anthropicMessageUsageIteration(try OpenRouter.AnthropicMessageUsageIteration.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type"]) { return .anthropicUnknownUsageIteration(try OpenRouter.AnthropicUnknownUsageIteration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicCompactionUsageIteration(let value): try OpenRouter.AnthropicCompactionUsageIteration.coder.json(value)
                case .anthropicMessageUsageIteration(let value): try OpenRouter.AnthropicMessageUsageIteration.coder.json(value)
                case .anthropicAdvisorMessageUsageIteration(let value): try OpenRouter.AnthropicAdvisorMessageUsageIteration.coder.json(value)
                case .anthropicUnknownUsageIteration(let value): try OpenRouter.AnthropicUnknownUsageIteration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
