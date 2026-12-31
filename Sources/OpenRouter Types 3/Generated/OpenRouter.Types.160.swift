public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum ORAnthropicNullableCaller: Hashable, Sendable, JSON.Coded {
        indirect case anthropicDirectCaller(OpenRouter.AnthropicDirectCaller)
        indirect case anthropicCodeExecution20250825Caller(OpenRouter.AnthropicCodeExecution20250825Caller)
        indirect case anthropicCodeExecution20260120Caller(OpenRouter.AnthropicCodeExecution20260120Caller)
        case other(JSON)
    }
}

extension OpenRouter.ORAnthropicNullableCaller {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("code_execution_20250825") {
                    return .anthropicCodeExecution20250825Caller(try OpenRouter.AnthropicCodeExecution20250825Caller.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("code_execution_20260120") {
                    return .anthropicCodeExecution20260120Caller(try OpenRouter.AnthropicCodeExecution20260120Caller.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("direct") { return .anthropicDirectCaller(try OpenRouter.AnthropicDirectCaller.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicDirectCaller(let value): try OpenRouter.AnthropicDirectCaller.coder.json(value)
                case .anthropicCodeExecution20250825Caller(let value): try OpenRouter.AnthropicCodeExecution20250825Caller.coder.json(value)
                case .anthropicCodeExecution20260120Caller(let value): try OpenRouter.AnthropicCodeExecution20260120Caller.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
