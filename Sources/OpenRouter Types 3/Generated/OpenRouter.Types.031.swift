public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatetimeServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DatetimeServerTool.TypeValue
        public var parameters: OpenRouter.DatetimeServerToolConfig?

        public init(parameters: OpenRouter.DatetimeServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterDatetime
        }

        private init(type: OpenRouter.DatetimeServerTool.TypeValue, parameters: OpenRouter.DatetimeServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.DatetimeServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DatetimeServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterDatetime = "openrouter:datetime"
    }
}
