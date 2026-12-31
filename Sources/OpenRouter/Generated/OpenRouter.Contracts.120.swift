public import OpenRouter_Contracts_3

extension OpenRouter.Path {
    public struct PrivateProviders: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var privateProviders: OpenRouter.Path.PrivateProviders { .init(contract: contract) }
}

extension OpenRouter.Path.PrivateProviders {
    public func list() async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.List { try await self.contract.privateProviders.list() }

    public func create(
        name: String,
        baseUrl: String? = nil,
        displayName: String? = nil,
        extraUpstreamHeaders: [String: String]? = nil,
        slug: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.Create {
        try await self.contract.privateProviders.create(
            OpenRouterContracts3.PrivateProviders.Request.Create(name: name, baseUrl: baseUrl, displayName: displayName, extraUpstreamHeaders: extraUpstreamHeaders, slug: slug)
        )
    }
}
