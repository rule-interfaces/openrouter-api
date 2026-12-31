public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatFormatJsonObjectConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ChatFormatJsonObjectConfig.TypeValue

        public init() {
            self.type = .jsonObject
        }

        private init(type: OpenRouter.ChatFormatJsonObjectConfig.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.ChatFormatJsonObjectConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFormatJsonObjectConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonObject = "json_object"
    }
}
