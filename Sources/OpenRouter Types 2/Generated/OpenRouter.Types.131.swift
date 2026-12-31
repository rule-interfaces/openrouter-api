public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefusalDoneEvent: Hashable, Sendable, JSON.Coded {
        public var contentIndex: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var refusal: String
        public var sequenceNumber: Int64
        public let type: OpenRouter.RefusalDoneEvent.TypeValue

        public init(contentIndex: Int64, itemId: String, outputIndex: Int64, refusal: String, sequenceNumber: Int64) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.refusal = refusal
            self.sequenceNumber = sequenceNumber
            self.type = .responseRefusalDone
        }

        private init(contentIndex: Int64, itemId: String, outputIndex: Int64, refusal: String, sequenceNumber: Int64, type: OpenRouter.RefusalDoneEvent.TypeValue) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.refusal = refusal
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.RefusalDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.RefusalDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseRefusalDone = "response.refusal.done"
    }
}
