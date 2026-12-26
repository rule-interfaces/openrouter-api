public import Byte
public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.File {
    public struct Content: Sendable {
        package let contract: OpenRouterContracts.API
        package let fileId: String
    }
}

extension OpenRouter.Path.File {
    public var content: OpenRouter.Path.File.Content { .init(contract: contract, fileId: fileId) }
}

extension OpenRouter.Path.File.Content {
    public func get(
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        provider: OpenRouterContracts2.Files.Content.Request.GetQuery.Provider? = nil
    ) async throws(OpenRouter.Failure) -> [Byte] {
        try await self.contract.files.content.get(fileId: self.fileId, OpenRouterContracts2.Files.Content.Request.GetQuery(workspaceId: workspaceId, provider: provider))
    }
}
