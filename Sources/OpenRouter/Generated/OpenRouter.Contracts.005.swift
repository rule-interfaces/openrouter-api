public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Analytics {
    public struct Meta: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Analytics {
    public var meta: OpenRouter.Path.Analytics.Meta { .init(contract: contract) }
}

extension OpenRouter.Path.Analytics.Meta {
    public func get() async throws(OpenRouter.Failure) -> OpenRouterContracts1.Analytics.Meta.Reply.Get { try await self.contract.analytics.meta.get() }
}
