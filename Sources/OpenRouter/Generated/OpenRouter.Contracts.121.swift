public import OpenRouter_Contracts_3

extension OpenRouter.Path.PrivateProviders {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let slug: String
    }
}

extension OpenRouter.Path.PrivateProviders {
    public func callAsFunction(_ slug: String) -> OpenRouter.Path.PrivateProviders.Item { .init(contract: contract, slug: slug) }
}

extension OpenRouter.Path.PrivateProviders.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.Get { try await self.contract.privateProviders.get(slug: self.slug) }

    public func update(
        baseUrl: String? = nil,
        displayName: String? = nil,
        extraUpstreamHeaders: [String: String]? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.Update {
        try await self.contract.privateProviders.update(
            slug: self.slug,
            OpenRouterContracts3.PrivateProviders.Request.Update(baseUrl: baseUrl, displayName: displayName, extraUpstreamHeaders: extraUpstreamHeaders)
        )
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.Delete { try await self.contract.privateProviders.delete(slug: self.slug) }
}
