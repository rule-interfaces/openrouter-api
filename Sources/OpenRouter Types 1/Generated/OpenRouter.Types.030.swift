public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatFormatTextConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ChatFormatTextConfig.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenRouter.ChatFormatTextConfig.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.ChatFormatTextConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFormatTextConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
