public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct KeyStep: Sendable {
        package let contract: OpenRouterContracts.API
        package let hash: String
    }
}

extension OpenRouter.Path {
    public func key(_ hash: String) -> OpenRouter.Path.KeyStep { .init(contract: contract, hash: hash) }
}

extension OpenRouter.Path.KeyStep {
    public func get() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.Get { try await self.contract.keys.get(hash: self.hash) }

    public func update(
        disabled: Bool? = nil,
        includeByokInLimit: Bool? = nil,
        limit: Double? = nil,
        limitReset: OpenRouterContracts2.Keys.Request.Update.LimitReset? = nil,
        name: String? = nil,
        tags: [OpenRouterContracts2.Keys.Request.Update.Tags]? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.Update {
        try await self.contract.keys.update(
            hash: self.hash,
            OpenRouterContracts2.Keys.Request.Update(disabled: disabled, includeByokInLimit: includeByokInLimit, limit: limit, limitReset: limitReset, name: name, tags: tags, workspaceId: workspaceId)
        )
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.Delete { try await self.contract.keys.delete(hash: self.hash) }
}
