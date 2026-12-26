public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentChatImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouter.AlignmentChatImage.ImageUrl
        public let type: OpenRouter.AlignmentChatImage.TypeValue

        public init(imageUrl: OpenRouter.AlignmentChatImage.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: OpenRouter.AlignmentChatImage.ImageUrl, type: OpenRouter.AlignmentChatImage.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouter.AlignmentChatImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AlignmentChatImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouter.AlignmentChatImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}
