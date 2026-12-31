public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var contentIndex: Int64
        public var delta: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.ReasoningDeltaEvent.TypeValue

        public init(contentIndex: Int64, delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.contentIndex = contentIndex
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseReasoningTextDelta
        }

        private init(contentIndex: Int64, delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.ReasoningDeltaEvent.TypeValue) {
            self.contentIndex = contentIndex
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.ReasoningDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningTextDelta = "response.reasoning_text.delta"
    }
}
