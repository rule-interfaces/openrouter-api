public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchCallCompletedEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.WebSearchCallCompletedEvent.TypeValue

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseWebSearchCallCompleted
        }

        private init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.WebSearchCallCompletedEvent.TypeValue) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.WebSearchCallCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.WebSearchCallCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseWebSearchCallCompleted = "response.web_search_call.completed"
    }
}
