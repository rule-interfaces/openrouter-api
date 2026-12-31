public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpHttpError: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public let type: OpenRouter.McpHttpError.TypeValue

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
            self.type = .httpError
        }

        private init(code: Int64, message: String, type: OpenRouter.McpHttpError.TypeValue) {
            self.code = code
            self.message = message
            self.type = type
        }
    }
}

extension OpenRouter.McpHttpError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpHttpError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpError = "http_error"
    }
}
