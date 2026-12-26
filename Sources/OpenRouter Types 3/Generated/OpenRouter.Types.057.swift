public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScimOrganizationRoleMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ScimOrganizationRoleMapping

        public init(data: OpenRouter.ScimOrganizationRoleMapping) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScimSyncJobResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ScimSyncJob

        public init(data: OpenRouter.ScimSyncJob) {
            self.data = data
        }
    }
}
