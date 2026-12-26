public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Presets {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let slug: String
    }
}

extension OpenRouter.Path.Presets {
    public func callAsFunction(_ slug: String) -> OpenRouter.Path.Presets.Item { .init(contract: contract, slug: slug) }
}

extension OpenRouter.Path.Presets.Item {
    public func get(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse {
        try await self.contract.presets.get(slug: self.slug, OpenRouterContracts2.Presets.Request.GetQuery(workspaceId: workspaceId))
    }

    public func delete(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse {
        try await self.contract.presets.delete(slug: self.slug, OpenRouterContracts2.Presets.Request.DeleteQuery(workspaceId: workspaceId))
    }

    public func createFromMessages(
        _ query: OpenRouterContracts2.Presets.Request.CreateFromMessagesQuery,
        _ request: OpenRouterContracts2.Presets.Request.CreateFromMessages
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreatePresetFromInferenceResponse {
        try await self.contract.presets.createFromMessages(slug: self.slug, query, request)
    }

    public func createFromResponses(
        _ query: OpenRouterContracts2.Presets.Request.CreateFromResponsesQuery,
        _ request: OpenRouterContracts2.Presets.Request.CreateFromResponses
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreatePresetFromInferenceResponse {
        try await self.contract.presets.createFromResponses(slug: self.slug, query, request)
    }

    public func restore(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse {
        try await self.contract.presets.restore(slug: self.slug, OpenRouterContracts2.Presets.Request.RestoreQuery(workspaceId: workspaceId))
    }
}
