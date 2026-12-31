public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallInputDoneEvent: Hashable, Sendable, JSON.Coded {
        public var input: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.CustomToolCallInputDoneEvent.TypeValue

        public init(input: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.input = input
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseCustomToolCallInputDone
        }

        private init(input: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.CustomToolCallInputDoneEvent.TypeValue) {
            self.input = input
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.CustomToolCallInputDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CustomToolCallInputDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCustomToolCallInputDone = "response.custom_tool_call_input.done"
    }
}
