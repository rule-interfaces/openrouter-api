public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicWebFetchToolResult: Hashable, Sendable, JSON.Coded {
        public var caller: OpenRouter.AnthropicCaller
        public var content: OpenRouter.AnthropicWebFetchContent
        public var toolUseId: String
        public let type: OpenRouter.AnthropicWebFetchToolResult.TypeValue

        public init(caller: OpenRouter.AnthropicCaller, content: OpenRouter.AnthropicWebFetchContent, toolUseId: String) {
            self.caller = caller
            self.content = content
            self.toolUseId = toolUseId
            self.type = .webFetchToolResult
        }

        private init(caller: OpenRouter.AnthropicCaller, content: OpenRouter.AnthropicWebFetchContent, toolUseId: String, type: OpenRouter.AnthropicWebFetchToolResult.TypeValue) {
            self.caller = caller
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicWebFetchToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicWebFetchToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webFetchToolResult = "web_fetch_tool_result"
    }
}
