public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentConfigurationUpdateItem: Hashable, Sendable, JSON.Coded {
        public var reasoning: OpenRouter.PersistentReasoningUpdate
        public let type: OpenRouter.PersistentConfigurationUpdateItem.TypeValue
        public var id: String?
        public var tools: OpenRouter.PersistentConfigurationUpdateTools?

        public init(reasoning: OpenRouter.PersistentReasoningUpdate, id: String? = nil, tools: OpenRouter.PersistentConfigurationUpdateTools? = nil) {
            self.reasoning = reasoning
            self.id = id
            self.tools = tools
            self.type = .configurationUpdate
        }

        private init(
            reasoning: OpenRouter.PersistentReasoningUpdate,
            type: OpenRouter.PersistentConfigurationUpdateItem.TypeValue,
            id: String?,
            tools: OpenRouter.PersistentConfigurationUpdateTools?
        ) {
            self.reasoning = reasoning
            self.type = type
            self.id = id
            self.tools = tools
        }
    }
}

extension OpenRouter.PersistentConfigurationUpdateItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.PersistentConfigurationUpdateItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configurationUpdate = "configuration_update"
    }
}
