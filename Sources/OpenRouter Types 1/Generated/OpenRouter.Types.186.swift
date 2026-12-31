public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionCallCompletedEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FusionCallCompletedEvent.TypeValue

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseFusionCallCompleted
        }

        private init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FusionCallCompletedEvent.TypeValue) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.FusionCallCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionCallCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFusionCallCompleted = "response.fusion_call.completed"
    }
}
