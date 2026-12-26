public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesAdvisorToolResultBlock: Hashable, Sendable, JSON.Coded {
        public var content: JSON
        public var toolUseId: String
        public let type: OpenRouter.MessagesAdvisorToolResultBlock.TypeValue

        public init(content: JSON, toolUseId: String) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = .advisorToolResult
        }

        private init(content: JSON, toolUseId: String, type: OpenRouter.MessagesAdvisorToolResultBlock.TypeValue) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.MessagesAdvisorToolResultBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesAdvisorToolResultBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advisorToolResult = "advisor_tool_result"
    }
}
