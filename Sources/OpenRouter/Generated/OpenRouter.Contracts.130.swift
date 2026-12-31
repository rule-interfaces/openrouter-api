public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Routing.ShadowRules {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Routing.ShadowRules {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Routing.ShadowRules.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Routing.ShadowRules.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.ShadowRuleResponse { try await self.contract.routing.shadowRules.get(id: self.id) }

    public func update(
        enabled: Bool? = nil,
        samplePercent: Int64? = nil,
        sourceModel: String? = nil,
        targetByokKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        targetEndpointId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        targetModel: String? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ShadowRuleResponse {
        try await self.contract.routing.shadowRules.update(
            id: self.id,
            OpenRouterContracts3.Routing.ShadowRules.Request.Update(
                enabled: enabled,
                samplePercent: samplePercent,
                sourceModel: sourceModel,
                targetByokKeyId: targetByokKeyId,
                targetEndpointId: targetEndpointId,
                targetModel: targetModel,
                workspaceId: workspaceId
            )
        )
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.DeleteShadowRuleResponse { try await self.contract.routing.shadowRules.delete(id: self.id) }
}
