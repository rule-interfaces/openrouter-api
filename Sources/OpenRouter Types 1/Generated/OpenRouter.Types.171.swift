public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterCallInterpretingEvent: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.CodeInterpreterCallInterpretingEvent.TypeValue

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseCodeInterpreterCallInterpreting
        }

        private init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.CodeInterpreterCallInterpretingEvent.TypeValue) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.CodeInterpreterCallInterpretingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodeInterpreterCallInterpretingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallInterpreting = "response.code_interpreter_call.interpreting"
    }
}
