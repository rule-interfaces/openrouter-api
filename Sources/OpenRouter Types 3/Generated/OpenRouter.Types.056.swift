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

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScimOrganizationRoleMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ScimOrganizationRoleMapping]
        public var roleMappingEnabled: Bool
        public var totalCount: Int64

        public init(data: [OpenRouter.ScimOrganizationRoleMapping], roleMappingEnabled: Bool, totalCount: Int64) {
            self.data = data
            self.roleMappingEnabled = roleMappingEnabled
            self.totalCount = totalCount
        }
    }
}
