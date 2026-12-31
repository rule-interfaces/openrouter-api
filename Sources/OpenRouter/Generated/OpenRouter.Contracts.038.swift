public import HTTP
public import HTTP_Router_Reply
public import OpenRouter_Contracts_1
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

    public func create(creditAmountUsd: String, idempotencyKey: String) async throws(OpenRouter.Failure) -> OpenRouter.CreditPurchaseResponse {
        try await self.contract.credits.purchases.create(
            OpenRouterContracts1.Credits.Purchases.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            OpenRouterContracts1.Credits.Purchases.Request.Create(creditAmountUsd: creditAmountUsd)
        ).body
    }

    public func createReply(
        creditAmountUsd: String,
        idempotencyKey: String
    ) async throws(OpenRouter.Failure) -> HTTP.Reply.Message<OpenRouterContracts1.Credits.Purchases.Reply.CreateHeaders, OpenRouter.CreditPurchaseResponse> {
        try await self.contract.credits.purchases.create(
            OpenRouterContracts1.Credits.Purchases.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            OpenRouterContracts1.Credits.Purchases.Request.Create(creditAmountUsd: creditAmountUsd)
        )
    }
}
