public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.PrivateEndpoints {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.PrivateEndpoints {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.PrivateEndpoints.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.PrivateEndpoints.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.PrivateEndpointResponse { try await self.contract.privateEndpoints.get(id: self.id) }

    public func update(
        baseUrl: String? = nil,
        declaredParameters: [OpenRouterContracts3.PrivateEndpoints.Request.Update.DeclaredParameters]? = nil,
        declaredRegion: OpenRouterContracts3.PrivateEndpoints.Request.Update.DeclaredRegion? = nil,
        declaredZdr: Bool? = nil,
        pricing: OpenRouterContracts3.PrivateEndpoints.Request.Update.Pricing? = nil,
        settings: OpenRouterContracts3.PrivateEndpoints.Request.Update.Settings? = nil,
        upstreamModelId: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.PrivateEndpointResponse {
        try await self.contract.privateEndpoints.update(
            id: self.id,
            OpenRouterContracts3.PrivateEndpoints.Request.Update(
                baseUrl: baseUrl,
                declaredParameters: declaredParameters,
                declaredRegion: declaredRegion,
                declaredZdr: declaredZdr,
                pricing: pricing,
                settings: settings,
                upstreamModelId: upstreamModelId
            )
        )
    }

    public func delete(draftOnly: OpenRouterContracts3.PrivateEndpoints.Request.DeleteQuery.DraftOnly? = nil) async throws(OpenRouter.Failure) -> OpenRouter.DeletePrivateEndpointResponse {
        try await self.contract.privateEndpoints.delete(id: self.id, OpenRouterContracts3.PrivateEndpoints.Request.DeleteQuery(draftOnly: draftOnly))
    }

    public func activate() async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse { try await self.contract.privateEndpoints.activate(id: self.id) }

    public func disable() async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse { try await self.contract.privateEndpoints.disable(id: self.id) }

    public func enable() async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse { try await self.contract.privateEndpoints.enable(id: self.id) }

    public func validate(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.PrivateEndpointValidationResponse {
        try await self.contract.privateEndpoints.validate(id: self.id, OpenRouterContracts3.PrivateEndpoints.Request.Validate(workspaceId: workspaceId))
    }
}
