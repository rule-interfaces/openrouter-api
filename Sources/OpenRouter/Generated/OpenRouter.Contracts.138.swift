public import HTTP
public import HTTP_Router_Reply
public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Scim {
    public struct SyncJobs: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Scim {
    public var syncJobs: OpenRouter.Path.Scim.SyncJobs { .init(contract: contract) }
}

extension OpenRouter.Path.Scim.SyncJobs {
    public func create() async throws(OpenRouter.Failure) -> OpenRouter.CreateScimSyncJobResponse { try await self.contract.scim.syncJobs.create().body }

    public func createReply() async throws(OpenRouter.Failure) -> HTTP.Reply.Message<OpenRouterContracts3.Scim.SyncJobs.Reply.CreateHeaders, OpenRouter.CreateScimSyncJobResponse> {
        try await self.contract.scim.syncJobs.create()
    }
}
