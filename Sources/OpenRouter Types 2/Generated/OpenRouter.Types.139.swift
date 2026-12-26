public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningSummaryTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var summaryIndex: Int64
        public let type: OpenRouter.ReasoningSummaryTextDeltaEvent.TypeValue

        public init(delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, summaryIndex: Int64) {
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.summaryIndex = summaryIndex
            self.type = .responseReasoningSummaryTextDelta
        }

        private init(delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, summaryIndex: Int64, type: OpenRouter.ReasoningSummaryTextDeltaEvent.TypeValue) {
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.summaryIndex = summaryIndex
            self.type = type
        }
    }
}

extension OpenRouter.ReasoningSummaryTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningSummaryTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryTextDelta = "response.reasoning_summary_text.delta"
    }
}
