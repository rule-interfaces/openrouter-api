public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterCallCodeDoneEvent: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.CodeInterpreterCallCodeDoneEvent.TypeValue

        public init(code: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.code = code
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseCodeInterpreterCallCodeDone
        }

        private init(code: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.CodeInterpreterCallCodeDoneEvent.TypeValue) {
            self.code = code
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.CodeInterpreterCallCodeDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodeInterpreterCallCodeDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallCodeDone = "response.code_interpreter_call_code.done"
    }
}
