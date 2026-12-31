public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenCompletedEvent: Hashable, Sendable, JSON.Coded {
        public var b64Json: String
        public var created: Int64
        public let type: OpenRouter.ImageGenCompletedEvent.TypeValue
        public var mediaType: String?
        public var usage: OpenRouter.ImageGenerationUsage?

        public init(b64Json: String, created: Int64, mediaType: String? = nil, usage: OpenRouter.ImageGenerationUsage? = nil) {
            self.b64Json = b64Json
            self.created = created
            self.mediaType = mediaType
            self.usage = usage
            self.type = .imageGenerationCompleted
        }

        private init(b64Json: String, created: Int64, type: OpenRouter.ImageGenCompletedEvent.TypeValue, mediaType: String?, usage: OpenRouter.ImageGenerationUsage?) {
            self.b64Json = b64Json
            self.created = created
            self.type = type
            self.mediaType = mediaType
            self.usage = usage
        }
    }
}

extension OpenRouter.ImageGenCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageGenCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGenerationCompleted = "image_generation.completed"
    }
}
