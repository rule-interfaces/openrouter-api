public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationUpdateItem: Hashable, Sendable, JSON.Coded {
        public var reasoning: OpenRouter.ConfigurationUpdateReasoning
        public let type: OpenRouter.ConfigurationUpdateItem.TypeValue
        public var id: String?

        public init(reasoning: OpenRouter.ConfigurationUpdateReasoning, id: String? = nil) {
            self.reasoning = reasoning
            self.id = id
            self.type = .configurationUpdate
        }

        private init(reasoning: OpenRouter.ConfigurationUpdateReasoning, type: OpenRouter.ConfigurationUpdateItem.TypeValue, id: String?) {
            self.reasoning = reasoning
            self.type = type
            self.id = id
        }
    }
}

extension OpenRouter.ConfigurationUpdateItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ConfigurationUpdateItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configurationUpdate = "configuration_update"
    }
}
