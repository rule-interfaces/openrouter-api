public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormatTextConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.FormatTextConfig.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenRouter.FormatTextConfig.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.FormatTextConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FormatTextConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
