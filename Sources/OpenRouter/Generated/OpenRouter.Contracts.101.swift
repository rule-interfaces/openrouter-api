public import OpenRouter_Types_1

extension OpenRouter.Path.Models {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let author: String
        package let slug: String
    }
}

extension OpenRouter.Path.Models {
    public func callAsFunction(_ author: String, _ slug: String) -> OpenRouter.Path.Models.Item { .init(contract: contract, author: author, slug: slug) }
}
