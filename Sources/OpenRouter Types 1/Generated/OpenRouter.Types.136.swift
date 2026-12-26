public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenPartialImageEvent: Hashable, Sendable, JSON.Coded {
        public var b64Json: String
        public var partialImageIndex: Int64
        public let type: OpenRouter.ImageGenPartialImageEvent.TypeValue

        public init(b64Json: String, partialImageIndex: Int64) {
            self.b64Json = b64Json
            self.partialImageIndex = partialImageIndex
            self.type = .imageGenerationPartialImage
        }

        private init(b64Json: String, partialImageIndex: Int64, type: OpenRouter.ImageGenPartialImageEvent.TypeValue) {
            self.b64Json = b64Json
            self.partialImageIndex = partialImageIndex
            self.type = type
        }
    }
}

extension OpenRouter.ImageGenPartialImageEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageGenPartialImageEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGenerationPartialImage = "image_generation.partial_image"
    }
}
