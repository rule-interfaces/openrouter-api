public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path.Byok {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Byok {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Byok.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Byok.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.GetBYOKKeyResponse { try await self.contract.byok.get(id: self.id) }

    public func update(
        allowedApiKeyHashes: [String]? = nil,
        allowedModels: [String]? = nil,
        allowedUserIds: [String]? = nil,
        declaredRegion: OpenRouterContracts1.Byok.Request.Update.DeclaredRegion? = nil,
        declaredZdr: Bool? = nil,
        disabled: Bool? = nil,
        isByokOnly: Bool? = nil,
        isExclusive: Bool? = nil,
        isFallback: Bool? = nil,
        isRequired: Bool? = nil,
        key: String? = nil,
        name: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.UpdateBYOKKeyResponse {
        try await self.contract.byok.update(
            id: self.id,
            OpenRouterContracts1.Byok.Request.Update(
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
                key: key,
                name: name
            )
        )
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.DeleteBYOKKeyResponse { try await self.contract.byok.delete(id: self.id) }
}
