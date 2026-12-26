public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter.Path.Api.Alpha {
    public struct Extractions: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Api.Alpha {
    public var extractions: OpenRouter.Path.Api.Alpha.Extractions { .init(contract: contract) }
}

extension OpenRouter.Path.Api.Alpha.Extractions {
    public func create(
        fields: [String: OpenRouterContracts1.Api.Alpha.Extractions.Request.Create.Fields],
        model: String,
        assets: [String: OpenRouter.ExtractionAsset]? = nil,
        provider: OpenRouterContracts1.Api.Alpha.Extractions.Request.Create.Provider? = nil,
        referenceDate: String? = nil,
        sessionId: String? = nil,
        state: String? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ExtractionsResponse {
        try await self.contract.api.alpha.extractions.create(
            OpenRouterContracts1.Api.Alpha.Extractions.Request.Create(
                fields: fields,
                model: model,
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
