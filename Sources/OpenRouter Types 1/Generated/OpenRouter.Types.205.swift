public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicBase64ImageSource: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var mediaType: OpenRouter.AnthropicBase64ImageSource.MediaType
        public let type: OpenRouter.AnthropicBase64ImageSource.TypeValue

        public init(data: String, mediaType: OpenRouter.AnthropicBase64ImageSource.MediaType) {
            self.data = data
            self.mediaType = mediaType
            self.type = .base64
        }

        private init(data: String, mediaType: OpenRouter.AnthropicBase64ImageSource.MediaType, type: OpenRouter.AnthropicBase64ImageSource.TypeValue) {
            self.data = data
            self.mediaType = mediaType
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicBase64ImageSource.MediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/jpeg": .imageJpeg
            case "image/png": .imagePng
            case "image/gif": .imageGif
            case "image/webp": .imageWebp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageJpeg: "image/jpeg"
        case .imagePng: "image/png"
        case .imageGif: "image/gif"
        case .imageWebp: "image/webp"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicBase64ImageSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicBase64ImageSource {
    public enum MediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageJpeg
        case imagePng
        case imageGif
        case imageWebp
        case other(String)
    }
}

extension OpenRouter.AnthropicBase64ImageSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}
