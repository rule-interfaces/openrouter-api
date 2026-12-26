public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct Presets: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var presets: OpenRouter.Path.Presets { .init(contract: contract) }
}

extension OpenRouter.Path.Presets {
    public func list(offset: Int64? = nil, limit: Int64? = nil, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListPresetsResponse {
        try await self.contract.presets.list(OpenRouterContracts2.Presets.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId))
    }
}
