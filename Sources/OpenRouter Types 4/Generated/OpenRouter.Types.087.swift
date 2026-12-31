public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var contentIndex: Int64
        public var delta: String
        public var itemId: String
        public var logprobs: [OpenRouter.StreamLogprob]
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.TextDeltaEvent.TypeValue

        public init(contentIndex: Int64, delta: String, itemId: String, logprobs: [OpenRouter.StreamLogprob], outputIndex: Int64, sequenceNumber: Int64) {
            self.contentIndex = contentIndex
            self.delta = delta
            self.itemId = itemId
            self.logprobs = logprobs
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseOutputTextDelta
        }

        private init(contentIndex: Int64, delta: String, itemId: String, logprobs: [OpenRouter.StreamLogprob], outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.TextDeltaEvent.TypeValue) {
            self.contentIndex = contentIndex
            self.delta = delta
            self.itemId = itemId
            self.logprobs = logprobs
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.TextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.TextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextDelta = "response.output_text.delta"
    }
}
