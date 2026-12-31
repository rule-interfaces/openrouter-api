public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponseCustomToolCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var input: String
        public var name: String
        public let type: OpenRouter.OpenAIResponseCustomToolCall.TypeValue
        public var async: Bool?
        public var id: String?
        public var namespace: String?

        public init(callId: String, input: String, name: String, async: Bool? = nil, id: String? = nil, namespace: String? = nil) {
            self.callId = callId
            self.input = input
            self.name = name
            self.async = async
            self.id = id
            self.namespace = namespace
            self.type = .customToolCall
        }

        private init(callId: String, input: String, name: String, type: OpenRouter.OpenAIResponseCustomToolCall.TypeValue, async: Bool?, id: String?, namespace: String?) {
            self.callId = callId
            self.input = input
            self.name = name
            self.type = type
            self.async = async
            self.id = id
            self.namespace = namespace
        }
    }
}

extension OpenRouter.OpenAIResponseCustomToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIResponseCustomToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}
