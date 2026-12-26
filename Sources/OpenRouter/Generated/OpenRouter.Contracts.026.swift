import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Batches {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: String
    }
}

extension OpenRouter.Path.Batches {
    public func callAsFunction(_ id: String) -> OpenRouter.Path.Batches.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Batches.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.BatchObject { try await self.contract.batches.get(id: self.id) }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.BatchDeletedObject { try await self.contract.batches.delete(id: self.id) }

    public func cancel() async throws(OpenRouter.Failure) -> OpenRouter.BatchObject { try await self.contract.batches.cancel(id: self.id) }
}
