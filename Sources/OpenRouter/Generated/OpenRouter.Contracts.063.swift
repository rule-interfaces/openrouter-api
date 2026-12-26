import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails.Policies {
    public struct Account: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Policies {
    public var account: OpenRouter.Path.Guardrails.Policies.Account { .init(contract: contract) }
}

extension OpenRouter.Path.Guardrails.Policies.Account {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListAccountGuardrailPoliciesResponse {
        try await self.contract.guardrails.policies.account.list(OpenRouterContracts2.Guardrails.Policies.Account.Request.ListQuery(offset: offset, limit: limit))
    }

    public func create(_ request: OpenRouter.AccountGuardrailPolicyRequest) async throws(OpenRouter.Failure) -> OpenRouter.AccountGuardrailPolicyResponse {
        try await self.contract.guardrails.policies.account.create(request)
    }
}
