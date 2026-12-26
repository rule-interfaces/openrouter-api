import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path.Oauth {
    public struct Jwks: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Oauth {
    public var jwks: OpenRouter.Path.Oauth.Jwks { .init(contract: contract) }
}

extension OpenRouter.Path.Oauth.Jwks {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.OAuthJwks { try await self.contract.oauth.jwks.get() }
}
