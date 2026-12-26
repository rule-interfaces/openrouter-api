public import Coder
public import IETF_RFC_9562
public import JSON
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Observability.Destinations {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Observability.Destinations {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Observability.Destinations.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Observability.Destinations.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.GetObservabilityDestinationResponse { try await self.contract.observability.destinations.get(id: self.id) }

    public func update(
        apiKeyHashes: [String]? = nil,
        broadcastGenerationCost: Bool? = nil,
        broadcastGenerationCostAllocation: Bool? = nil,
        broadcastGenerationIdentity: Bool? = nil,
        broadcastGenerationRequestContext: Bool? = nil,
        config: JSON? = nil,
        enabled: Bool? = nil,
        filterRules: OpenRouterContracts2.Observability.Destinations.Request.Update.FilterRules? = nil,
        name: String? = nil,
        privacyMode: Bool? = nil,
        regions: [OpenRouterContracts2.Observability.Destinations.Request.Update.Regions]? = nil,
        samplingRate: Double? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.UpdateObservabilityDestinationResponse {
        try await self.contract.observability.destinations.update(
            id: self.id,
            OpenRouterContracts2.Observability.Destinations.Request.Update(
                apiKeyHashes: apiKeyHashes,
                broadcastGenerationCost: broadcastGenerationCost,
                broadcastGenerationCostAllocation: broadcastGenerationCostAllocation,
                broadcastGenerationIdentity: broadcastGenerationIdentity,
                broadcastGenerationRequestContext: broadcastGenerationRequestContext,
                config: config,
                enabled: enabled,
                filterRules: filterRules,
                name: name,
                privacyMode: privacyMode,
                regions: regions,
                samplingRate: samplingRate
            )
        )
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.DeleteObservabilityDestinationResponse { try await self.contract.observability.destinations.delete(id: self.id) }
}
