import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Vault {
    public struct Secrets: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Vault {
    public var secrets: OpenRouter.Path.Vault.Secrets { .init(contract: contract) }
}

extension OpenRouter.Path.Vault.Secrets {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.VaultSecretListResponse {
        try await self.contract.vault.secrets.list(OpenRouterContracts3.Vault.Secrets.Request.ListQuery(limit: limit, offset: offset))
    }
}
