public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicContainerUpload: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public let type: OpenRouter.AnthropicContainerUpload.TypeValue

        public init(fileId: String) {
            self.fileId = fileId
            self.type = .containerUpload
        }

        private init(fileId: String, type: OpenRouter.AnthropicContainerUpload.TypeValue) {
            self.fileId = fileId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicContainerUpload.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicContainerUpload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerUpload = "container_upload"
    }
}
