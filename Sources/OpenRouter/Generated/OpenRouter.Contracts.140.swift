public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path {
    public struct Systemone: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var systemone: OpenRouter.Path.Systemone { .init(contract: contract) }
}

extension OpenRouter.Path.Systemone {
    public func create(
        model: String,
        questions: [String: OpenRouterContracts3.Systemone.Request.Create.Questions],
        state: OpenRouterContracts3.Systemone.Request.Create.State,
        assets: [String: OpenRouter.DecisionsImageAsset]? = nil,
        provider: OpenRouterContracts3.Systemone.Request.Create.Provider? = nil,
        sessionId: String? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.DecisionsResponse {
        try await self.contract.systemone.create(
            OpenRouterContracts3.Systemone.Request.Create(model: model, questions: questions, state: state, assets: assets, provider: provider, sessionId: sessionId, trace: trace, user: user)
        )
    }
}
