public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Presets.Item {
    public struct Versions: Sendable {
        package let contract: OpenRouterContracts.API
        package let slug: String
    }
}

extension OpenRouter.Path.Presets.Item {
    public var versions: OpenRouter.Path.Presets.Item.Versions { .init(contract: contract, slug: slug) }
}

extension OpenRouter.Path.Presets.Item.Versions {
    public func list(offset: Int64? = nil, limit: Int64? = nil, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListPresetVersionsResponse {
        try await self.contract.presets.versions.list(slug: self.slug, OpenRouterContracts2.Presets.Versions.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId))
    }
}
