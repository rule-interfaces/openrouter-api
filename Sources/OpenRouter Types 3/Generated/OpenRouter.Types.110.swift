public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningSummaryPartAddedEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var outputIndex: Int64
        public var part: OpenRouter.ReasoningSummaryText
        public var sequenceNumber: Int64
        public var summaryIndex: Int64
        public let type: OpenRouter.ReasoningSummaryPartAddedEvent.TypeValue

        public init(itemId: String, outputIndex: Int64, part: OpenRouter.ReasoningSummaryText, sequenceNumber: Int64, summaryIndex: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.summaryIndex = summaryIndex
            self.type = .responseReasoningSummaryPartAdded
        }

        private init(itemId: String, outputIndex: Int64, part: OpenRouter.ReasoningSummaryText, sequenceNumber: Int64, summaryIndex: Int64, type: OpenRouter.ReasoningSummaryPartAddedEvent.TypeValue) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.summaryIndex = summaryIndex
            self.type = type
        }
    }
}

extension OpenRouter.ReasoningSummaryPartAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningSummaryPartAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryPartAdded = "response.reasoning_summary_part.added"
    }
}
