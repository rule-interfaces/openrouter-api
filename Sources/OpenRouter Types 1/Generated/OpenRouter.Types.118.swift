import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicFile: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.AnthropicFile.Shape
        public var createdAt: String
        public var downloadable: Bool
        public var filename: String
        public var id: String
        public var mimeType: String
        public var sizeBytes: Int64
        public let type: OpenRouter.AnthropicFile.TypeValue

        public init(createdAt: String, downloadable: Bool, filename: String, id: String, mimeType: String, sizeBytes: Int64) {
            self.createdAt = createdAt
            self.downloadable = downloadable
            self.filename = filename
            self.id = id
            self.mimeType = mimeType
            self.sizeBytes = sizeBytes
            self.shape = .anthropic
            self.type = .file
        }

        private init(
            shape: OpenRouter.AnthropicFile.Shape,
            createdAt: String,
            downloadable: Bool,
            filename: String,
            id: String,
            mimeType: String,
            sizeBytes: Int64,
            type: OpenRouter.AnthropicFile.TypeValue
        ) {
            self.shape = shape
            self.createdAt = createdAt
            self.downloadable = downloadable
            self.filename = filename
            self.id = id
            self.mimeType = mimeType
            self.sizeBytes = sizeBytes
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicFile.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicFile.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicFile {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropic
    }
}

extension OpenRouter.AnthropicFile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
