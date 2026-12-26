public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpCallArgumentsDoneEvent: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.McpCallArgumentsDoneEvent.TypeValue

        public init(arguments: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.arguments = arguments
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseMcpCallArgumentsDone
        }

        private init(arguments: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.McpCallArgumentsDoneEvent.TypeValue) {
            self.arguments = arguments
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.McpCallArgumentsDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpCallArgumentsDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpCallArgumentsDone = "response.mcp_call_arguments.done"
    }
}
