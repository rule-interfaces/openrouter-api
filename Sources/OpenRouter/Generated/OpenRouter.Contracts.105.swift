public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path.Oauth {
    public struct Token: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Oauth {
    public var token: OpenRouter.Path.Oauth.Token { .init(contract: contract) }
}

extension OpenRouter.Path.Oauth.Token {
    public func create(
        subjectToken: String,
        federationPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        requestedTokenType: String? = nil,
        resource: String? = nil,
        scope: OpenRouterContracts2.Oauth.Token.Request.Create.Scope? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.TokenExchangeResponse {
        try await self.contract.oauth.token.create(
            OpenRouterContracts2.Oauth.Token.Request.Create(
                subjectToken: subjectToken,
                federationPolicyId: federationPolicyId,
                requestedTokenType: requestedTokenType,
                resource: resource,
                scope: scope
            )
        )
    }
}
