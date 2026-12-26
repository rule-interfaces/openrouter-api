public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails.Policies.Account {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Policies.Account {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Guardrails.Policies.Account.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Guardrails.Policies.Account.Item {
    public func replace(_ request: OpenRouter.AccountGuardrailPolicyRequest) async throws(OpenRouter.Failure) -> OpenRouter.AccountGuardrailPolicyResponse {
        try await self.contract.guardrails.policies.account.replace(id: self.id, request)
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.DeleteGuardrailPolicyResponse { try await self.contract.guardrails.policies.account.delete(id: self.id) }
}
