public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct Byok: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var byok: OpenRouter.Path.Byok { .init(contract: contract) }
}

extension OpenRouter.Path.Byok {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        provider: OpenRouterContracts1.Byok.Request.ListQuery.Provider? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ListBYOKKeysResponse {
        try await self.contract.byok.list(OpenRouterContracts1.Byok.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId, provider: provider))
    }

    public func create(
        key: String,
        provider: OpenRouterContracts1.Byok.Request.Create.Provider,
        allowedApiKeyHashes: [String]? = nil,
        allowedModels: [String]? = nil,
        allowedUserIds: [String]? = nil,
        declaredRegion: OpenRouterContracts1.Byok.Request.Create.DeclaredRegion? = nil,
        declaredZdr: Bool? = nil,
        disabled: Bool? = nil,
        isByokOnly: Bool? = nil,
        isExclusive: Bool? = nil,
        isFallback: Bool? = nil,
        isRequired: Bool? = nil,
        name: String? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreateBYOKKeyResponse {
        try await self.contract.byok.create(
            OpenRouterContracts1.Byok.Request.Create(
                key: key,
                provider: provider,
                allowedApiKeyHashes: allowedApiKeyHashes,
                allowedModels: allowedModels,
                allowedUserIds: allowedUserIds,
                declaredRegion: declaredRegion,
                declaredZdr: declaredZdr,
                disabled: disabled,
                isByokOnly: isByokOnly,
                isExclusive: isExclusive,
                isFallback: isFallback,
                isRequired: isRequired,
                name: name,
                workspaceId: workspaceId
            )
        )
    }
}
