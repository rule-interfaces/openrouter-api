public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path {
    public struct Workspaces: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var workspaces: OpenRouter.Path.Workspaces { .init(contract: contract) }
}

extension OpenRouter.Path.Workspaces {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListWorkspacesResponse {
        try await self.contract.workspaces.list(OpenRouterContracts3.Workspaces.Request.ListQuery(offset: offset, limit: limit))
    }

    public func create(
        name: String,
        slug: String,
        defaultImageModel: String? = nil,
        defaultProviderSort: String? = nil,
        defaultTextModel: String? = nil,
        description: String? = nil,
        disabledServerTools: [OpenRouterContracts3.Workspaces.Request.Create.DisabledServerTools]? = nil,
        ioLoggingApiKeyIds: [Int64]? = nil,
        ioLoggingSamplingRate: Double? = nil,
        isDataDiscountLoggingEnabled: Bool? = nil,
        isObservabilityBroadcastEnabled: Bool? = nil,
        isObservabilityIoLoggingEnabled: Bool? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreateWorkspaceResponse {
        try await self.contract.workspaces.create(
            OpenRouterContracts3.Workspaces.Request.Create(
                name: name,
                slug: slug,
                defaultImageModel: defaultImageModel,
                defaultProviderSort: defaultProviderSort,
                defaultTextModel: defaultTextModel,
                description: description,
                disabledServerTools: disabledServerTools,
                ioLoggingApiKeyIds: ioLoggingApiKeyIds,
                ioLoggingSamplingRate: ioLoggingSamplingRate,
                isDataDiscountLoggingEnabled: isDataDiscountLoggingEnabled,
                isObservabilityBroadcastEnabled: isObservabilityBroadcastEnabled,
                isObservabilityIoLoggingEnabled: isObservabilityIoLoggingEnabled
            )
        )
    }
}
