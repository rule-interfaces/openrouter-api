public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionCallPanelFailedEvent: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var itemId: String
        public var model: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FusionCallPanelFailedEvent.TypeValue
        public var statusCode: Int64?

        public init(error: String, itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64, statusCode: Int64? = nil) {
            self.error = error
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.statusCode = statusCode
            self.type = .responseFusionCallPanelFailed
        }

        private init(error: String, itemId: String, model: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FusionCallPanelFailedEvent.TypeValue, statusCode: Int64?) {
            self.error = error
            self.itemId = itemId
            self.model = model
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
            self.statusCode = statusCode
        }
    }
}

extension OpenRouter.FusionCallPanelFailedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionCallPanelFailedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFusionCallPanelFailed = "response.fusion_call.panel.failed"
    }
}
