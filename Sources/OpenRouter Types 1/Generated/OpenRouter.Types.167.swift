public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenCallGeneratingEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.ImageGenCallGeneratingEvent.TypeValue

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseImageGenerationCallGenerating
        }

        private init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.ImageGenCallGeneratingEvent.TypeValue) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.ImageGenCallGeneratingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageGenCallGeneratingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseImageGenerationCallGenerating = "response.image_generation_call.generating"
    }
}
