public import OpenRouter_Contracts_2
public import OpenRouter_Types

extension OpenRouter.Path.Models.Item {
    public struct Endpoints: Sendable {
        package let contract: OpenRouterContracts.API
        package let author: String
        package let slug: String
    }
}

extension OpenRouter.Path.Models.Item {
    public var endpoints: OpenRouter.Path.Models.Item.Endpoints { .init(contract: contract, author: author, slug: slug) }
}

extension OpenRouter.Path.Models.Item.Endpoints {
    public func list() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Models.Endpoints.Reply.List { try await self.contract.models.endpoints.list(author: self.author, slug: self.slug) }
}
