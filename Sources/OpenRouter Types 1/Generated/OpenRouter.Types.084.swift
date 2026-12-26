public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrameImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouter.FrameImage.ImageUrl
        public let type: OpenRouter.FrameImage.TypeValue
        public var frameType: OpenRouter.FrameImage.FrameType

        public init(imageUrl: OpenRouter.FrameImage.ImageUrl, frameType: OpenRouter.FrameImage.FrameType) {
            self.imageUrl = imageUrl
            self.frameType = frameType
            self.type = .imageUrl
        }

        private init(imageUrl: OpenRouter.FrameImage.ImageUrl, type: OpenRouter.FrameImage.TypeValue, frameType: OpenRouter.FrameImage.FrameType) {
            self.imageUrl = imageUrl
            self.type = type
            self.frameType = frameType
        }
    }
}

extension OpenRouter.FrameImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FrameImage.FrameType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_frame": .firstFrame
            case "last_frame": .lastFrame
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstFrame: "first_frame"
        case .lastFrame: "last_frame"
        case .other(let value): value
        }
    }
}

extension OpenRouter.FrameImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouter.FrameImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenRouter.FrameImage {
    public enum FrameType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstFrame
        case lastFrame
        case other(String)
    }
}
