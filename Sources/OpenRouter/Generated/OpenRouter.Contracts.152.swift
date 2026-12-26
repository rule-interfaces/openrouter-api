public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Vault.Intern.Secrets {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let name: String
    }
}

extension OpenRouter.Path.Vault.Intern.Secrets {
    public func callAsFunction(_ name: String) -> OpenRouter.Path.Vault.Intern.Secrets.Item { .init(contract: contract, internId: internId, name: name) }
}

extension OpenRouter.Path.Vault.Intern.Secrets.Item {
    public func replace(hosts: [String], value: String) async throws(OpenRouter.Failure) -> OpenRouter.VaultSecretResponse {
        try await self.contract.vault.interns.secrets.replace(internId: self.internId, name: self.name, OpenRouterContracts3.Vault.Interns.Secrets.Request.Replace(hosts: hosts, value: value))
    }

    public func delete() async throws(OpenRouter.Failure) { try await self.contract.vault.interns.secrets.delete(internId: self.internId, name: self.name) }
}
