public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Models {
    public struct User: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Models {
    public var user: OpenRouter.Path.Models.User { .init(contract: contract) }
}

extension OpenRouter.Path.Models.User {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        outputModalities: String? = nil,
        sort: OpenRouterContracts2.Models.User.Request.ListQuery.Sort? = nil,
        client: OpenRouterContracts2.Models.User.Request.ListQuery.Client? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ModelsListResponse {
        try await self.contract.models.user.list(OpenRouterContracts2.Models.User.Request.ListQuery(offset: offset, limit: limit, outputModalities: outputModalities, sort: sort, client: client))
    }
}
