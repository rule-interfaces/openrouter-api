public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionCallPanelReasoningDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: String
        public var itemId: String
        public var model: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FusionCallPanelReasoningDeltaEvent.TypeValue

        public init(delta: String, itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.delta = delta
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseFusionCallPanelReasoningDelta
        }

        private init(delta: String, itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FusionCallPanelReasoningDeltaEvent.TypeValue) {
            self.delta = delta
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.FusionCallPanelReasoningDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionCallPanelReasoningDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFusionCallPanelReasoningDelta = "response.fusion_call.panel.reasoning.delta"
    }
}
