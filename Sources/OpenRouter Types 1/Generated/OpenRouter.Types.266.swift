public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicDirectCaller: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicDirectCaller.TypeValue

        public init() {
            self.type = .direct
        }

        private init(type: OpenRouter.AnthropicDirectCaller.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicDirectCaller.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicDirectCaller {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case direct
    }
}
