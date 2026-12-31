public import OpenRouter_Contracts_3
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct PrivateEndpoints: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var privateEndpoints: OpenRouter.Path.PrivateEndpoints { .init(contract: contract) }
}

extension OpenRouter.Path.PrivateEndpoints {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.ListPrivateEndpointsResponse { try await self.contract.privateEndpoints.list() }

    public func create(
        modelPermaslug: String,
        providerSlug: String,
        upstreamModelId: String,
        activate: OpenRouter.PrivateEndpointActivation? = nil,
        baseUrl: String? = nil,
        declaredParameters: [OpenRouterContracts3.PrivateEndpoints.Request.Create.DeclaredParameters]? = nil,
        declaredRegion: OpenRouterContracts3.PrivateEndpoints.Request.Create.DeclaredRegion? = nil,
        declaredZdr: Bool? = nil,
        pricing: OpenRouter.PrivateEndpointPricing? = nil,
        settings: OpenRouter.UpdatePrivateEndpointSettingsRequest? = nil,
        idempotencyKey: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse {
        try await self.contract.privateEndpoints.create(
            OpenRouterContracts3.PrivateEndpoints.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            OpenRouterContracts3.PrivateEndpoints.Request.Create(
                modelPermaslug: modelPermaslug,
                providerSlug: providerSlug,
                upstreamModelId: upstreamModelId,
                activate: activate,
                baseUrl: baseUrl,
                declaredParameters: declaredParameters,
                declaredRegion: declaredRegion,
                declaredZdr: declaredZdr,
                pricing: pricing,
                settings: settings
            )
        )
    }
}
