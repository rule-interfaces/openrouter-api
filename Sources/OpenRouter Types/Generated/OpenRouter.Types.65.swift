public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamEventsResponseIncomplete: Hashable, Sendable, JSON.Coded {
        public var response: OpenRouter.OpenResponsesResult
        public var sequenceNumber: Int64
        public let type: OpenRouter.StreamEventsResponseIncomplete.TypeValue

        @inline(never)
        public init(response: OpenRouter.OpenResponsesResult, sequenceNumber: Int64) {
            self.response = response
            self.sequenceNumber = sequenceNumber
            self.type = .responseIncomplete
        }

        private init(response: OpenRouter.OpenResponsesResult, sequenceNumber: Int64, type: OpenRouter.StreamEventsResponseIncomplete.TypeValue) {
            self.response = response
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.StreamEventsResponseIncomplete.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.StreamEventsResponseIncomplete {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseIncomplete = "response.incomplete"
    }
}
