public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDetailServerToolCall: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var result: String
        public var toolName: String
        public let type: OpenRouter.ReasoningDetailServerToolCall.TypeValue
        public var format: String?
        public var id: String?
        public var index: Int64?
        public var toolCallId: String?

        public init(arguments: String, result: String, toolName: String, format: String? = nil, id: String? = nil, index: Int64? = nil, toolCallId: String? = nil) {
            self.arguments = arguments
            self.result = result
            self.toolName = toolName
            self.format = format
            self.id = id
            self.index = index
            self.toolCallId = toolCallId
            self.type = .reasoningServerToolCall
        }

        private init(arguments: String, result: String, toolName: String, type: OpenRouter.ReasoningDetailServerToolCall.TypeValue, format: String?, id: String?, index: Int64?, toolCallId: String?) {
            self.arguments = arguments
            self.result = result
            self.toolName = toolName
            self.type = type
            self.format = format
            self.id = id
            self.index = index
            self.toolCallId = toolCallId
        }
    }
}

extension OpenRouter.ReasoningDetailServerToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningDetailServerToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningServerToolCall = "reasoning.server_tool_call"
    }
}
