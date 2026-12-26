public import Coder
public import IETF_RFC_9562
public import JSON
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Observability {
    public struct Destinations: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Observability {
    public var destinations: OpenRouter.Path.Observability.Destinations { .init(contract: contract) }
}

extension OpenRouter.Path.Observability.Destinations {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ListObservabilityDestinationsResponse {
        try await self.contract.observability.destinations.list(OpenRouterContracts2.Observability.Destinations.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId))
    }

    public func create(
        config: JSON,
        name: String,
        type: OpenRouterContracts2.Observability.Destinations.Request.Create.TypeValue,
        apiKeyHashes: [String]? = nil,
        broadcastGenerationCost: Bool? = nil,
        broadcastGenerationCostAllocation: Bool? = nil,
        broadcastGenerationIdentity: Bool? = nil,
        broadcastGenerationRequestContext: Bool? = nil,
        enabled: Bool? = nil,
        filterRules: OpenRouter.ObservabilityFilterRulesConfigNullable? = nil,
        privacyMode: Bool? = nil,
        regions: [OpenRouterContracts2.Observability.Destinations.Request.Create.Regions]? = nil,
        samplingRate: Double? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreateObservabilityDestinationResponse {
        try await self.contract.observability.destinations.create(
            OpenRouterContracts2.Observability.Destinations.Request.Create(
                config: config,
                name: name,
                type: type,
                apiKeyHashes: apiKeyHashes,
                broadcastGenerationCost: broadcastGenerationCost,
                broadcastGenerationCostAllocation: broadcastGenerationCostAllocation,
                broadcastGenerationIdentity: broadcastGenerationIdentity,
                broadcastGenerationRequestContext: broadcastGenerationRequestContext,
                enabled: enabled,
                filterRules: filterRules,
                privacyMode: privacyMode,
                regions: regions,
                samplingRate: samplingRate,
                workspaceId: workspaceId
            )
        )
    }
}
