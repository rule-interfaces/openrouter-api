public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextDoneEvent: Hashable, Sendable, JSON.Coded {
        public var contentIndex: Int64
        public var itemId: String
        public var logprobs: [OpenRouter.StreamLogprob]
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var text: String
        public let type: OpenRouter.TextDoneEvent.TypeValue

        public init(contentIndex: Int64, itemId: String, logprobs: [OpenRouter.StreamLogprob], outputIndex: Int64, sequenceNumber: Int64, text: String) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.logprobs = logprobs
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.text = text
            self.type = .responseOutputTextDone
        }

        private init(contentIndex: Int64, itemId: String, logprobs: [OpenRouter.StreamLogprob], outputIndex: Int64, sequenceNumber: Int64, text: String, type: OpenRouter.TextDoneEvent.TypeValue) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.logprobs = logprobs
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.TextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.TextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextDone = "response.output_text.done"
    }
}
