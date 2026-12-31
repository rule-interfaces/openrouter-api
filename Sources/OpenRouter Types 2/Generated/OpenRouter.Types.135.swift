public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningSummaryTextDoneEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var summaryIndex: Int64
        public var text: String
        public let type: OpenRouter.ReasoningSummaryTextDoneEvent.TypeValue

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, summaryIndex: Int64, text: String) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.summaryIndex = summaryIndex
            self.text = text
            self.type = .responseReasoningSummaryTextDone
        }

        private init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, summaryIndex: Int64, text: String, type: OpenRouter.ReasoningSummaryTextDoneEvent.TypeValue) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.summaryIndex = summaryIndex
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.ReasoningSummaryTextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningSummaryTextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryTextDone = "response.reasoning_summary_text.done"
    }
}
