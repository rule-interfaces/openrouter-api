public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentPartImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouter.ContentPartImage.ImageUrl
        public let type: OpenRouter.ContentPartImage.TypeValue

        public init(imageUrl: OpenRouter.ContentPartImage.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: OpenRouter.ContentPartImage.ImageUrl, type: OpenRouter.ContentPartImage.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouter.ContentPartImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContentPartImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouter.ContentPartImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}
