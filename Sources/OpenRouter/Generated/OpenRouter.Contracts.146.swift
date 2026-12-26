import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Vault.Secrets {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let name: String
    }
}

extension OpenRouter.Path.Vault.Secrets {
    public func callAsFunction(_ name: String) -> OpenRouter.Path.Vault.Secrets.Item { .init(contract: contract, name: name) }
}

extension OpenRouter.Path.Vault.Secrets.Item {
    public func replace(hosts: [String], value: String) async throws(OpenRouter.Failure) -> OpenRouter.VaultSecretResponse {
        try await self.contract.vault.secrets.replace(name: self.name, OpenRouterContracts3.Vault.Secrets.Request.Replace(hosts: hosts, value: value))
    }

    public func delete() async throws(OpenRouter.Failure) { try await self.contract.vault.secrets.delete(name: self.name) }
}
