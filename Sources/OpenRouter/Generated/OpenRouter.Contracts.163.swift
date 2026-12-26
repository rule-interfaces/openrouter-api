public import Byte
import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Container.File {
    public struct Content: Sendable {
        package let contract: OpenRouterContracts.API
        package let containerId: String
        package let fileId: String
    }
}

extension OpenRouter.Path.Container.File {
    public var content: OpenRouter.Path.Container.File.Content { .init(contract: contract, containerId: containerId, fileId: fileId) }
}

extension OpenRouter.Path.Container.File.Content {
    public func get() async throws(OpenRouter.Failure) -> [Byte] { try await self.contract.containers.files.content.get(containerId: self.containerId, fileId: self.fileId) }
}
