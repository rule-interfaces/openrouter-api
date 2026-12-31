public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentConfigurationUpdateTools: Hashable, Sendable, JSON.Coded {
        public var add: [OpenRouter.PersistentUpdateAddedTool]

        public init(add: [OpenRouter.PersistentUpdateAddedTool]) {
            self.add = add
        }
    }
}
