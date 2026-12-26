public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path {
    public struct Rerank: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var rerank: OpenRouter.Path.Rerank { .init(contract: contract) }
}

extension OpenRouter.Path.Rerank {
    public func create(
        documents: [OpenRouterContracts3.Rerank.Request.Create.Documents],
        model: String,
        query: String,
        provider: OpenRouterContracts3.Rerank.Request.Create.Provider? = nil,
        sessionId: String? = nil,
        topN: Int64? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts3.Rerank.Reply.Create {
        try await self.contract.rerank.create(
            OpenRouterContracts3.Rerank.Request.Create(documents: documents, model: model, query: query, provider: provider, sessionId: sessionId, topN: topN, trace: trace, user: user)
        )
    }
}
