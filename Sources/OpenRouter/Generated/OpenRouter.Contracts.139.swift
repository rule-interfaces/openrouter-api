public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Scim.SyncJobs {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Scim.SyncJobs {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Scim.SyncJobs.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Scim.SyncJobs.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.GetScimSyncJobResponse { try await self.contract.scim.syncJobs.get(id: self.id) }
}
