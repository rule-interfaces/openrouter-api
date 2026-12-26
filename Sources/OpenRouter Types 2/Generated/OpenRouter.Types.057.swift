import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterFile: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.OpenRouterFile.Shape
        public var createdAt: String
        public var downloadable: Bool
        public var filename: String
        public var id: String
        public var mimeType: String
        public var sizeBytes: Int64
        public let type: OpenRouter.OpenRouterFile.TypeValue

        public init(createdAt: String, downloadable: Bool, filename: String, id: String, mimeType: String, sizeBytes: Int64) {
            self.createdAt = createdAt
            self.downloadable = downloadable
            self.filename = filename
            self.id = id
            self.mimeType = mimeType
            self.sizeBytes = sizeBytes
            self.shape = .openrouter
            self.type = .file
        }

        private init(
            shape: OpenRouter.OpenRouterFile.Shape,
            createdAt: String,
            downloadable: Bool,
            filename: String,
            id: String,
            mimeType: String,
            sizeBytes: Int64,
            type: OpenRouter.OpenRouterFile.TypeValue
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

extension OpenRouter.OpenRouterFile.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.OpenRouterFile.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenRouterFile {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouter
    }
}

extension OpenRouter.OpenRouterFile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
