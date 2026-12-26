public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionCallPanelDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: String
        public var itemId: String
        public var model: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FusionCallPanelDeltaEvent.TypeValue

        public init(delta: String, itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.delta = delta
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseFusionCallPanelDelta
        }

        private init(delta: String, itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FusionCallPanelDeltaEvent.TypeValue) {
            self.delta = delta
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.FusionCallPanelDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionCallPanelDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFusionCallPanelDelta = "response.fusion_call.panel.delta"
    }
}
