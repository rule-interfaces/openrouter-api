public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Auth.Keys {
    public struct Code: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Auth.Keys {
    public var code: OpenRouter.Path.Auth.Keys.Code { .init(contract: contract) }
}

extension OpenRouter.Path.Auth.Keys.Code {
    public func create(
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        codeChallenge: String? = nil,
        codeChallengeMethod: OpenRouterContracts1.Auth.Keys.Code.Request.Create.CodeChallengeMethod? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        keyLabel: String? = nil,
        limit: Double? = nil,
        usageLimitType: OpenRouterContracts1.Auth.Keys.Code.Request.Create.UsageLimitType? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Auth.Keys.Code.Reply.Create {
        try await self.contract.auth.keys.code.create(
            OpenRouterContracts1.Auth.Keys.Code.Request.Create(
                callbackUrl: callbackUrl,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                expiresAt: expiresAt,
                keyLabel: keyLabel,
                limit: limit,
                usageLimitType: usageLimitType,
                workspaceId: workspaceId
            )
        )
    }
}
