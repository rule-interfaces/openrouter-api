public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Vault.Intern {
    public struct Secrets: Sendable {
        package let contract: OpenRouterContracts.API
        package let internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Vault.Intern {
    public var secrets: OpenRouter.Path.Vault.Intern.Secrets { .init(contract: contract, internId: internId) }
}

extension OpenRouter.Path.Vault.Intern.Secrets {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.VaultSecretListResponse {
        try await self.contract.vault.interns.secrets.list(internId: self.internId, OpenRouterContracts3.Vault.Interns.Secrets.Request.ListQuery(limit: limit, offset: offset))
    }
}
