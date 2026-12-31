public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionCallPanelAddedEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var model: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FusionCallPanelAddedEvent.TypeValue

        public init(itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseFusionCallPanelAdded
        }

        private init(itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FusionCallPanelAddedEvent.TypeValue) {
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.FusionCallPanelAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionCallPanelAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFusionCallPanelAdded = "response.fusion_call.panel.added"
    }
}
