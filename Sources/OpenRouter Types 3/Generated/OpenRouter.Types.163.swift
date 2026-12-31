public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentUpdateAddedTool: Hashable, Sendable, JSON.Coded {
        public var definition: OpenRouter.PersistentUpdateClockToolDefinition

        public init(definition: OpenRouter.PersistentUpdateClockToolDefinition) {
            self.definition = definition
        }
    }
}
