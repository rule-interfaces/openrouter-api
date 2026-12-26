public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path {
    public struct Embeddings: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var embeddings: OpenRouter.Path.Embeddings { .init(contract: contract) }
}

extension OpenRouter.Path.Embeddings {
    public func create(
        input: OpenRouterContracts1.Embeddings.Request.Create.Input,
        model: String,
        dimensions: Int64? = nil,
        encodingFormat: OpenRouterContracts1.Embeddings.Request.Create.EncodingFormat? = nil,
        inputType: String? = nil,
        provider: OpenRouterContracts1.Embeddings.Request.Create.Provider? = nil,
        sessionId: String? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Embeddings.Reply.Create {
        try await self.contract.embeddings.create(
            OpenRouterContracts1.Embeddings.Request.Create(
                input: input,
                model: model,
                dimensions: dimensions,
                encodingFormat: encodingFormat,
                inputType: inputType,
                provider: provider,
                sessionId: sessionId,
                trace: trace,
                user: user
            )
        )
    }
}
