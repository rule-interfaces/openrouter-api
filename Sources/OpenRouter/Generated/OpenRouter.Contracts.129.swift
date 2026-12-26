public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Routing.ShadowRules {
    public struct Targets: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Routing.ShadowRules {
    public var targets: OpenRouter.Path.Routing.ShadowRules.Targets { .init(contract: contract) }
}

extension OpenRouter.Path.Routing.ShadowRules.Targets {
    public func list(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, model: String? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListShadowRuleTargetsResponse {
        try await self.contract.routing.shadowRules.targets.list(OpenRouterContracts3.Routing.ShadowRules.Targets.Request.ListQuery(workspaceId: workspaceId, model: model))
    }
}
