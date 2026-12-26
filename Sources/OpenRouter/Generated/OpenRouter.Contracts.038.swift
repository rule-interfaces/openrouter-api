public import HTTP
public import HTTP_Router_Reply
public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Credits {
    public struct Purchases: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Credits {
    public var purchases: OpenRouter.Path.Credits.Purchases { .init(contract: contract) }
}

extension OpenRouter.Path.Credits.Purchases {
    public func get() async throws(OpenRouter.Failure) -> String { try await self.contract.credits.purchases.get() }

    public func create(
        _ headers: OpenRouterContracts1.Credits.Purchases.Request.CreateHeaders,
        _ request: OpenRouterContracts1.Credits.Purchases.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreditPurchaseResponse {
        try await self.contract.credits.purchases.create(headers, request).body
    }

    public func createReply(
        _ headers: OpenRouterContracts1.Credits.Purchases.Request.CreateHeaders,
        _ request: OpenRouterContracts1.Credits.Purchases.Request.Create
    ) async throws(OpenRouter.Failure) -> HTTP.Reply.Message<OpenRouterContracts1.Credits.Purchases.Reply.CreateHeaders, OpenRouter.CreditPurchaseResponse> {
        try await self.contract.credits.purchases.create(headers, request)
    }
}
