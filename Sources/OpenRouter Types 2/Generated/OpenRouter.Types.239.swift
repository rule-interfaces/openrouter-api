public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesToolSearchToolReference: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public let type: OpenRouter.MessagesToolSearchToolReference.TypeValue

        public init(toolName: String) {
            self.toolName = toolName
            self.type = .toolReference
        }

        private init(toolName: String, type: OpenRouter.MessagesToolSearchToolReference.TypeValue) {
            self.toolName = toolName
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolSearchToolReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolSearchToolReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolReference = "tool_reference"
    }
}
