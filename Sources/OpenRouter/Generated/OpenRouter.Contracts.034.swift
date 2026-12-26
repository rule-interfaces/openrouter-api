import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Classifications {
    public struct Task: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Classifications {
    public var task: OpenRouter.Path.Classifications.Task { .init(contract: contract) }
}

extension OpenRouter.Path.Classifications.Task {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.TaskClassificationResponse {
        try await self.contract.classifications.task.get(OpenRouterContracts1.Classifications.Task.Request.GetQuery())
    }
}
