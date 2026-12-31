public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormatJsonObjectConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.FormatJsonObjectConfig.TypeValue

        public init() {
            self.type = .jsonObject
        }

        private init(type: OpenRouter.FormatJsonObjectConfig.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.FormatJsonObjectConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FormatJsonObjectConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonObject = "json_object"
    }
}
