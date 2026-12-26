public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallInputDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.CustomToolCallInputDeltaEvent.TypeValue

        public init(delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseCustomToolCallInputDelta
        }

        private init(delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.CustomToolCallInputDeltaEvent.TypeValue) {
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.CustomToolCallInputDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CustomToolCallInputDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCustomToolCallInputDelta = "response.custom_tool_call_input.delta"
    }
}
