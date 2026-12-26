public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.FilesServerTool.TypeValue
        public var parameters: JSON?

        public init(parameters: JSON? = nil) {
            self.parameters = parameters
            self.type = .openrouterFiles
        }

        private init(type: OpenRouter.FilesServerTool.TypeValue, parameters: JSON?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.FilesServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FilesServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterFiles = "openrouter:files"
    }
}
