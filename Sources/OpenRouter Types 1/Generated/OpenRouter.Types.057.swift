public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageEditDetail: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: OpenRouter.ImageEditDetail.Format
        public let type: OpenRouter.ImageEditDetail.TypeValue
        public var id: String?

        public init(data: String, format: OpenRouter.ImageEditDetail.Format, id: String? = nil) {
            self.data = data
            self.format = format
            self.id = id
            self.type = .imageEditEncrypted
        }

        private init(data: String, format: OpenRouter.ImageEditDetail.Format, type: OpenRouter.ImageEditDetail.TypeValue, id: String?) {
            self.data = data
            self.format = format
            self.type = type
            self.id = id
        }
    }
}

extension OpenRouter.ImageEditDetail.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openai-images-v1": .openaiImagesV1
            case "google-gemini-v1": .googleGeminiV1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openaiImagesV1: "openai-images-v1"
        case .googleGeminiV1: "google-gemini-v1"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageEditDetail.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageEditDetail {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openaiImagesV1
        case googleGeminiV1
        case other(String)
    }
}

extension OpenRouter.ImageEditDetail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageEditEncrypted = "image_edit.encrypted"
    }
}
