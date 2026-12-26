import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Container {
    public struct Files: Sendable {
        package let contract: OpenRouterContracts.API
        package let containerId: String
    }
}

extension OpenRouter.Path.Container {
    public var files: OpenRouter.Path.Container.Files { .init(contract: contract, containerId: containerId) }
}

extension OpenRouter.Path.Container.Files {
    public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ContainerFileListResponse {
        try await self.contract.containers.files.list(containerId: self.containerId, OpenRouterContracts1.Containers.Files.Request.ListQuery(limit: limit, after: after))
    }
}
