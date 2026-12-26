public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path {
    public struct Decisions: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var decisions: OpenRouter.Path.Decisions { .init(contract: contract) }
}

extension OpenRouter.Path.Decisions {
    public func create(
        model: String,
        questions: [String: OpenRouterContracts1.Decisions.Request.Create.Questions],
        assets: [String: OpenRouter.ExtractionAsset]? = nil,
        provider: OpenRouterContracts1.Decisions.Request.Create.Provider? = nil,
        referenceDate: String? = nil,
        sessionId: String? = nil,
        state: OpenRouterContracts1.Decisions.Request.Create.State? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.DecisionsV1Response {
        try await self.contract.decisions.create(
            OpenRouterContracts1.Decisions.Request.Create(
                model: model,
                questions: questions,
                assets: assets,
                provider: provider,
                referenceDate: referenceDate,
                sessionId: sessionId,
                state: state,
                trace: trace,
                user: user
            )
        )
    }
}
