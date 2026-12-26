public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicAdvisorToolResult: Hashable, Sendable, JSON.Coded {
        public var content: JSON
        public var toolUseId: String
        public let type: OpenRouter.AnthropicAdvisorToolResult.TypeValue

        public init(content: JSON, toolUseId: String) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = .advisorToolResult
        }

        private init(content: JSON, toolUseId: String, type: OpenRouter.AnthropicAdvisorToolResult.TypeValue) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicAdvisorToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicAdvisorToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advisorToolResult = "advisor_tool_result"
    }
}
