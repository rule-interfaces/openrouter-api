public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCallArgsDoneEvent: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var itemId: String
        public var name: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FunctionCallArgsDoneEvent.TypeValue

        public init(arguments: String, itemId: String, name: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.arguments = arguments
            self.itemId = itemId
            self.name = name
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseFunctionCallArgumentsDone
        }

        private init(arguments: String, itemId: String, name: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FunctionCallArgsDoneEvent.TypeValue) {
            self.arguments = arguments
            self.itemId = itemId
            self.name = name
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.FunctionCallArgsDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FunctionCallArgsDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFunctionCallArgumentsDone = "response.function_call_arguments.done"
    }
}
