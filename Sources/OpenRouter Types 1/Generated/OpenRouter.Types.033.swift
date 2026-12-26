public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatFormatPythonConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ChatFormatPythonConfig.TypeValue

        public init() {
            self.type = .python
        }

        private init(type: OpenRouter.ChatFormatPythonConfig.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.ChatFormatPythonConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFormatPythonConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case python
    }
}
