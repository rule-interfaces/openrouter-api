public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicOnDemandCompaction: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicOnDemandCompaction.TypeValue
        public var instructions: String?

        public init(instructions: String? = nil) {
            self.instructions = instructions
            self.type = .summarize
        }

        private init(type: OpenRouter.AnthropicOnDemandCompaction.TypeValue, instructions: String?) {
            self.type = type
            self.instructions = instructions
        }
    }
}

extension OpenRouter.AnthropicOnDemandCompaction.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicOnDemandCompaction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summarize
    }
}
