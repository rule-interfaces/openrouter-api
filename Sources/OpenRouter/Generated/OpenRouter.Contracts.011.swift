public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path.Api.Alpha {
    public struct Decisions: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Api.Alpha {
    public var decisions: OpenRouter.Path.Api.Alpha.Decisions { .init(contract: contract) }
}

extension OpenRouter.Path.Api.Alpha.Decisions {
    public func create(
        model: String,
        questions: [String: OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.Questions],
        state: OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.State,
        assets: [String: OpenRouter.DecisionsImageAsset]? = nil,
        provider: OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.Provider? = nil,
        sessionId: String? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.DecisionsResponse {
        try await self.contract.api.alpha.decisions.create(
            OpenRouterContracts1.Api.Alpha.Decisions.Request.Create(
                model: model,
                questions: questions,
                state: state,
                assets: assets,
                provider: provider,
                sessionId: sessionId,
                trace: trace,
                user: user
            )
        )
    }
}
