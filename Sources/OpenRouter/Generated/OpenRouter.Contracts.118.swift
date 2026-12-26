public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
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
        _ headers: OpenRouterContracts3.PrivateEndpoints.Request.CreateHeaders,
        _ request: OpenRouterContracts3.PrivateEndpoints.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.ManagedPrivateEndpointResponse {
        try await self.contract.privateEndpoints.create(headers, request)
    }
}
