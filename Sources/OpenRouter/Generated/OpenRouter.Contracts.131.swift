public import Coder
public import IETF_RFC_3339
public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Routing {
    public struct ProviderConfig: Sendable {
        package let contract: OpenRouterContracts.API
        package let workspaceId: String
    }
}

extension OpenRouter.Path.Routing {
    public func providerConfig(_ workspaceId: String) -> OpenRouter.Path.Routing.ProviderConfig { .init(contract: contract, workspaceId: workspaceId) }
}

extension OpenRouter.Path.Routing.ProviderConfig {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.ProviderRoutingConfigResponse { try await self.contract.routing.providerConfigs.get(workspaceId: self.workspaceId) }

    public func update(
        default: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default]? = nil,
        models: [String: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models]]? = nil,
        requestOverrides: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ProviderRoutingConfigResponse {
        try await self.contract.routing.providerConfigs.update(
            workspaceId: self.workspaceId,
            OpenRouterContracts3.Routing.ProviderConfigs.Request.Update(default: `default`, models: models, requestOverrides: requestOverrides, updatedAt: updatedAt)
        )
    }

    public func delete(updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.DeleteProviderRoutingConfigResponse {
        try await self.contract.routing.providerConfigs.delete(workspaceId: self.workspaceId, OpenRouterContracts3.Routing.ProviderConfigs.Request.DeleteQuery(updatedAt: updatedAt))
    }
}
