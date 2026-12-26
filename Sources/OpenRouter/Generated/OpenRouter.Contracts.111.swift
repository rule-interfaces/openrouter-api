public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Organization {
    public struct Settings: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Organization {
    public var settings: OpenRouter.Path.Organization.Settings { .init(contract: contract) }
}

extension OpenRouter.Path.Organization.Settings {
    public func get() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Organization.Settings.Reply.Get { try await self.contract.organization.settings.get() }

    public func update(
        apiKeyTagPolicy: OpenRouter.ApiKeyTagPolicyRequest? = nil,
        isFilteredModelCatalogEnabled: Bool? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Organization.Settings.Reply.Update {
        try await self.contract.organization.settings.update(
            OpenRouterContracts2.Organization.Settings.Request.Update(apiKeyTagPolicy: apiKeyTagPolicy, isFilteredModelCatalogEnabled: isFilteredModelCatalogEnabled)
        )
    }
}
