public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.Workspaces {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: String
    }
}

extension OpenRouter.Path.Workspaces {
    public func callAsFunction(_ id: String) -> OpenRouter.Path.Workspaces.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Workspaces.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.GetWorkspaceResponse { try await self.contract.workspaces.get(id: self.id) }

    public func update(
        apiKeyTagPolicy: OpenRouterContracts3.Workspaces.Request.Update.ApiKeyTagPolicy? = nil,
        defaultImageModel: String? = nil,
        defaultProviderSort: String? = nil,
        defaultTextModel: String? = nil,
        description: String? = nil,
        disabledServerTools: [OpenRouterContracts3.Workspaces.Request.Update.DisabledServerTools]? = nil,
        ioLoggingApiKeyIds: [Int64]? = nil,
        ioLoggingSamplingRate: Double? = nil,
        isDataDiscountLoggingEnabled: Bool? = nil,
        isObservabilityBroadcastEnabled: Bool? = nil,
        isObservabilityIoLoggingEnabled: Bool? = nil,
        name: String? = nil,
        shadowApiKeyHash: String? = nil,
        slug: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.UpdateWorkspaceResponse {
        try await self.contract.workspaces.update(
            id: self.id,
            OpenRouterContracts3.Workspaces.Request.Update(
                apiKeyTagPolicy: apiKeyTagPolicy,
                defaultImageModel: defaultImageModel,
                defaultProviderSort: defaultProviderSort,
                defaultTextModel: defaultTextModel,
                description: description,
                disabledServerTools: disabledServerTools,
                ioLoggingApiKeyIds: ioLoggingApiKeyIds,
                ioLoggingSamplingRate: ioLoggingSamplingRate,
                isDataDiscountLoggingEnabled: isDataDiscountLoggingEnabled,
                isObservabilityBroadcastEnabled: isObservabilityBroadcastEnabled,
                isObservabilityIoLoggingEnabled: isObservabilityIoLoggingEnabled,
                name: name,
                shadowApiKeyHash: shadowApiKeyHash,
                slug: slug
            )
        )
    }

    public func delete(confirmDefaultWorkspaceDeletion: Bool? = nil) async throws(OpenRouter.Failure) -> OpenRouter.DeleteWorkspaceResponse {
        try await self.contract.workspaces.delete(id: self.id, OpenRouterContracts3.Workspaces.Request.DeleteQuery(confirmDefaultWorkspaceDeletion: confirmDefaultWorkspaceDeletion))
    }
}
