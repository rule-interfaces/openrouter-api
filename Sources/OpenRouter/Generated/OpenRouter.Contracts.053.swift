public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562
public import OpenRouter_Contracts_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path {
    public struct Files: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var files: OpenRouter.Path.Files { .init(contract: contract) }
}

extension OpenRouter.Path.Files {
    public func list(
        limit: Int64? = nil,
        cursor: String? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        provider: OpenRouterContracts1.Files.Request.ListQuery.Provider? = nil,
        after: String? = nil,
        afterId: String? = nil,
        beforeId: String? = nil,
        order: OpenRouterContracts1.Files.Request.ListQuery.Order? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.FileListResponse {
        try await self.contract.files.list(
            OpenRouterContracts1.Files.Request.ListQuery(limit: limit, cursor: cursor, workspaceId: workspaceId, provider: provider, after: after, afterId: afterId, beforeId: beforeId, order: order)
        )
    }

    public func create(
        file: HTTP.Body.Multipart.File,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        provider: OpenRouterContracts1.Files.Request.CreateQuery.Provider? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.FileResponse {
        try await self.contract.files.create(OpenRouterContracts1.Files.Request.CreateQuery(workspaceId: workspaceId, provider: provider), OpenRouterContracts1.Files.Request.Create(file: file))
    }
}
