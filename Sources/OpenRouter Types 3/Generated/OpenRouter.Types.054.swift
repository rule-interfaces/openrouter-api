public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScimGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ScimGroup]
        public var totalCount: Int64

        public init(data: [OpenRouter.ScimGroup], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
