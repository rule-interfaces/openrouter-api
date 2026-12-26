public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPresetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.Preset]
        public var totalCount: Int64

        public init(data: [OpenRouter.Preset], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalReasoning: Hashable, Sendable, JSON.Coded {
        public var persistent: OpenRouter.PersistentReasoning

        public init(persistent: OpenRouter.PersistentReasoning) {
            self.persistent = persistent
        }
    }
}
