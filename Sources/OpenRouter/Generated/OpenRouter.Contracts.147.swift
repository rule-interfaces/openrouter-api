public import Coder
public import IETF_RFC_9562
public import OpenRouter_Types_1

extension OpenRouter.Path.Vault {
    public struct Intern: Sendable {
        package let contract: OpenRouterContracts.API
        package let internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Vault {
    public func intern(_ internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Vault.Intern { .init(contract: contract, internId: internId) }
}
