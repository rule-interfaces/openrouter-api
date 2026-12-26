public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Auth {
    public struct Keys: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Auth {
    public var keys: OpenRouter.Path.Auth.Keys { .init(contract: contract) }
}

extension OpenRouter.Path.Auth.Keys {
    public func create(
        code: String,
        codeChallengeMethod: OpenRouterContracts1.Auth.Keys.Request.Create.CodeChallengeMethod? = nil,
        codeVerifier: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Auth.Keys.Reply.Create {
        try await self.contract.auth.keys.create(OpenRouterContracts1.Auth.Keys.Request.Create(code: code, codeChallengeMethod: codeChallengeMethod, codeVerifier: codeVerifier))
    }
}
