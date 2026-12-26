public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter.Path.Routing {
    public struct ShadowRules: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Routing {
    public var shadowRules: OpenRouter.Path.Routing.ShadowRules { .init(contract: contract) }
}

extension OpenRouter.Path.Routing.ShadowRules {
    public func list(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.ListShadowRulesResponse {
        try await self.contract.routing.shadowRules.list(OpenRouterContracts3.Routing.ShadowRules.Request.ListQuery(workspaceId: workspaceId))
    }

    public func create(
        sourceModel: String,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        enabled: Bool? = nil,
        samplePercent: Int64? = nil,
        targetByokKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        targetEndpointId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        targetModel: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ShadowRuleResponse {
        try await self.contract.routing.shadowRules.create(
            OpenRouterContracts3.Routing.ShadowRules.Request.Create(
                sourceModel: sourceModel,
                workspaceId: workspaceId,
                enabled: enabled,
                samplePercent: samplePercent,
                targetByokKeyId: targetByokKeyId,
                targetEndpointId: targetEndpointId,
                targetModel: targetModel
            )
        )
    }
}
