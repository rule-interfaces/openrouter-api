public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionCallPanelCompletedEvent: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var itemId: String
        public var model: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FusionCallPanelCompletedEvent.TypeValue

        public init(content: String, itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.content = content
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseFusionCallPanelCompleted
        }

        private init(content: String, itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FusionCallPanelCompletedEvent.TypeValue) {
            self.content = content
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.FusionCallPanelCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionCallPanelCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFusionCallPanelCompleted = "response.fusion_call.panel.completed"
    }
}
