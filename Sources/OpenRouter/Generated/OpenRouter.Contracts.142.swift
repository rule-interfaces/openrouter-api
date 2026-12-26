import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Tools {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let name: String
    }
}

extension OpenRouter.Path.Tools {
    public func callAsFunction(_ name: String) -> OpenRouter.Path.Tools.Item { .init(contract: contract, name: name) }
}

extension OpenRouter.Path.Tools.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.GetToolResponse { try await self.contract.tools.get(name: self.name) }
}
