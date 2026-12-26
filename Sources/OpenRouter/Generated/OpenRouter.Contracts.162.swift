import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Container {
    public struct File: Sendable {
        package let contract: OpenRouterContracts.API
        package let containerId: String
        package let fileId: String
    }
}

extension OpenRouter.Path.Container {
    public func file(_ fileId: String) -> OpenRouter.Path.Container.File { .init(contract: contract, containerId: containerId, fileId: fileId) }
}

extension OpenRouter.Path.Container.File {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.ContainerFile { try await self.contract.containers.files.get(containerId: self.containerId, fileId: self.fileId) }

    public func promote() async throws(OpenRouter.Failure) -> OpenRouter.FileResponse { try await self.contract.containers.files.promote(containerId: self.containerId, fileId: self.fileId) }
}
