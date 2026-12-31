public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScimGroupMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ScimGroupMapping

        public init(data: OpenRouter.ScimGroupMapping) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScimGroupMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ScimGroupMapping

        public init(data: OpenRouter.ScimGroupMapping) {
            self.data = data
        }
    }
}
