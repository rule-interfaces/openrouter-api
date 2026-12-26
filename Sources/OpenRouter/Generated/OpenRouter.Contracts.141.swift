public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Tools: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var tools: OpenRouter.Path.Tools { .init(contract: contract) }
}

extension OpenRouter.Path.Tools {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        apiFormat: OpenRouterContracts3.Tools.Request.ListQuery.ApiFormat? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ListToolsResponse {
        try await self.contract.tools.list(OpenRouterContracts3.Tools.Request.ListQuery(offset: offset, limit: limit, apiFormat: apiFormat))
    }
}
