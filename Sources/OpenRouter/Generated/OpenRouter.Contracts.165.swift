public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct File: Sendable {
        package let contract: OpenRouterContracts.API
        package let fileId: String
    }
}

extension OpenRouter.Path {
    public func file(_ fileId: String) -> OpenRouter.Path.File { .init(contract: contract, fileId: fileId) }
}

extension OpenRouter.Path.File {
    public func get(
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        provider: OpenRouterContracts2.Files.Request.GetQuery.Provider? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.FileResponse {
        try await self.contract.files.get(fileId: self.fileId, OpenRouterContracts2.Files.Request.GetQuery(workspaceId: workspaceId, provider: provider))
    }

    public func delete(
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        provider: OpenRouterContracts2.Files.Request.DeleteQuery.Provider? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.FileDeleteResponse {
        try await self.contract.files.delete(fileId: self.fileId, OpenRouterContracts2.Files.Request.DeleteQuery(workspaceId: workspaceId, provider: provider))
    }
}
