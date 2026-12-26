public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenCallPartialImageEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var outputIndex: Int64
        public var partialImageB64: String
        public var partialImageIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.ImageGenCallPartialImageEvent.TypeValue

        public init(itemId: String, outputIndex: Int64, partialImageB64: String, partialImageIndex: Int64, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.partialImageB64 = partialImageB64
            self.partialImageIndex = partialImageIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseImageGenerationCallPartialImage
        }

        private init(itemId: String, outputIndex: Int64, partialImageB64: String, partialImageIndex: Int64, sequenceNumber: Int64, type: OpenRouter.ImageGenCallPartialImageEvent.TypeValue) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.partialImageB64 = partialImageB64
            self.partialImageIndex = partialImageIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.ImageGenCallPartialImageEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageGenCallPartialImageEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseImageGenerationCallPartialImage = "response.image_generation_call.partial_image"
    }
}
