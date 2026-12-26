public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExternalUsersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ExternalUser]
        public var totalCount: Int64

        public init(data: [OpenRouter.ExternalUser], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalUserResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ExternalUser

        public init(data: OpenRouter.ExternalUser) {
            self.data = data
        }
    }
}
