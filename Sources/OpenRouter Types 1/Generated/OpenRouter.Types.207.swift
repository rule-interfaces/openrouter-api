public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicFileDocumentSource: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public let type: OpenRouter.AnthropicFileDocumentSource.TypeValue

        public init(fileId: String) {
            self.fileId = fileId
            self.type = .file
        }

        private init(fileId: String, type: OpenRouter.AnthropicFileDocumentSource.TypeValue) {
            self.fileId = fileId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicFileDocumentSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicFileDocumentSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
