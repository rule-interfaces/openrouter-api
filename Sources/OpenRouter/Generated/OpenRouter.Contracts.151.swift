public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Vault.Intern.Secrets {
    public struct Copy: Sendable {
        package let contract: OpenRouterContracts.API
        package let internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Vault.Intern.Secrets {
    public var copy: OpenRouter.Path.Vault.Intern.Secrets.Copy { .init(contract: contract, internId: internId) }
}

extension OpenRouter.Path.Vault.Intern.Secrets.Copy {
    public func create(names: [String]) async throws(OpenRouter.Failure) -> OpenRouter.VaultSecretCopyResponse {
        try await self.contract.vault.interns.secrets.copy.create(internId: self.internId, OpenRouterContracts3.Vault.Interns.Secrets.Copy.Request.Create(names: names))
    }
}
