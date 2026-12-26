public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDoneEvent: Hashable, Sendable, JSON.Coded {
        public var contentIndex: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var text: String
        public let type: OpenRouter.ReasoningDoneEvent.TypeValue

        public init(contentIndex: Int64, itemId: String, outputIndex: Int64, sequenceNumber: Int64, text: String) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.text = text
            self.type = .responseReasoningTextDone
        }

        private init(contentIndex: Int64, itemId: String, outputIndex: Int64, sequenceNumber: Int64, text: String, type: OpenRouter.ReasoningDoneEvent.TypeValue) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.ReasoningDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningTextDone = "response.reasoning_text.done"
    }
}
