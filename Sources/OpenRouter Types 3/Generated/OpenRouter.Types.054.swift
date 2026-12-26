public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListShadowRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ShadowRule]

        public init(data: [OpenRouter.ShadowRule]) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScimGroupMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ScimGroupMapping]
        public var totalCount: Int64

        public init(data: [OpenRouter.ScimGroupMapping], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
