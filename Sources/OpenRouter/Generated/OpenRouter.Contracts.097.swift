import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.ModelDetails {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let author: String
        package let slug: String
    }
}

extension OpenRouter.Path.ModelDetails {
    public func callAsFunction(_ author: String, _ slug: String) -> OpenRouter.Path.ModelDetails.Item { .init(contract: contract, author: author, slug: slug) }
}

extension OpenRouter.Path.ModelDetails.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.ModelResponse { try await self.contract.modelDetails.get(author: self.author, slug: self.slug) }
}
