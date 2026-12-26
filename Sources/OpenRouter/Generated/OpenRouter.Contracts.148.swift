public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Vault.Intern {
    public struct Connections: Sendable {
        package let contract: OpenRouterContracts.API
        package let internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Vault.Intern {
    public var connections: OpenRouter.Path.Vault.Intern.Connections { .init(contract: contract, internId: internId) }
}

extension OpenRouter.Path.Vault.Intern.Connections {
    public func list() async throws(OpenRouter.Failure) -> OpenRouterContracts3.Vault.Interns.Connections.Reply.List {
        try await self.contract.vault.interns.connections.list(internId: self.internId)
    }
}
