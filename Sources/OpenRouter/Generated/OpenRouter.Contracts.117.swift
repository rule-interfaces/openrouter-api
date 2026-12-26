public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Presets.Item {
    public struct Version: Sendable {
        package let contract: OpenRouterContracts.API
        package let slug: String
        package let version: String
    }
}

extension OpenRouter.Path.Presets.Item {
    public func version(_ version: String) -> OpenRouter.Path.Presets.Item.Version { .init(contract: contract, slug: slug, version: version) }
}

extension OpenRouter.Path.Presets.Item.Version {
    public func get(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetVersionResponse {
        try await self.contract.presets.versions.get(slug: self.slug, version: self.version, OpenRouterContracts2.Presets.Versions.Request.GetQuery(workspaceId: workspaceId))
    }
}
