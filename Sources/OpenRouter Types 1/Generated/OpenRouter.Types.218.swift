public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterImageOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.CodeInterpreterImageOutput.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .image
        }

        private init(type: OpenRouter.CodeInterpreterImageOutput.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenRouter.CodeInterpreterImageOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodeInterpreterImageOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
