import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path {
    public struct Activity: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var activity: OpenRouter.Path.Activity { .init(contract: contract) }
}

extension OpenRouter.Path.Activity {
    public func get(
        date: String? = nil,
        apiKeyHash: String? = nil,
        userId: String? = nil,
        groupBy: String? = nil,
        workspaceId: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ActivityResponse {
        try await self.contract.activity.get(OpenRouterContracts1.Activity.Request.GetQuery(date: date, apiKeyHash: apiKeyHash, userId: userId, groupBy: groupBy, workspaceId: workspaceId))
    }
}
