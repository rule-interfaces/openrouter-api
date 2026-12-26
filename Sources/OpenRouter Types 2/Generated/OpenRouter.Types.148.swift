public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpCallArgumentsDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: String
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.McpCallArgumentsDeltaEvent.TypeValue

        public init(delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseMcpCallArgumentsDelta
        }

        private init(delta: String, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.McpCallArgumentsDeltaEvent.TypeValue) {
            self.delta = delta
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.McpCallArgumentsDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpCallArgumentsDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpCallArgumentsDelta = "response.mcp_call_arguments.delta"
    }
}
