public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatContentImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouter.ChatContentImage.ImageUrl
        public let type: OpenRouter.ChatContentImage.TypeValue

        public init(imageUrl: OpenRouter.ChatContentImage.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: OpenRouter.ChatContentImage.ImageUrl, type: OpenRouter.ChatContentImage.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouter.ChatContentImage.ImageUrl.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            case "original": .original
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .original: "original"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ChatContentImage.ImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case original
        case other(String)
    }
}

extension OpenRouter.ChatContentImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatContentImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var detail: OpenRouter.ChatContentImage.ImageUrl.Detail?

        public init(url: String, detail: OpenRouter.ChatContentImage.ImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}

extension OpenRouter.ChatContentImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}
