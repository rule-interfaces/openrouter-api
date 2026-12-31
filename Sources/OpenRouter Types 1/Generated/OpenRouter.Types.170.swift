public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterCallInProgressEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.CodeInterpreterCallInProgressEvent.TypeValue

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseCodeInterpreterCallInProgress
        }

        private init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.CodeInterpreterCallInProgressEvent.TypeValue) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.CodeInterpreterCallInProgressEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodeInterpreterCallInProgressEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallInProgress = "response.code_interpreter_call.in_progress"
    }
}
