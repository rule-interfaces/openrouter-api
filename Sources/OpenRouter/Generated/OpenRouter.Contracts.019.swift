public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter.Path.Audio {
    public struct Transcriptions: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Audio {
    public var transcriptions: OpenRouter.Path.Audio.Transcriptions { .init(contract: contract) }
}

extension OpenRouter.Path.Audio.Transcriptions {
    public func create(
        inputAudio: OpenRouter.STTInputAudio,
        model: String,
        diarize: Bool? = nil,
        keyterms: [String]? = nil,
        language: String? = nil,
        prompt: String? = nil,
        provider: OpenRouterContracts1.Audio.Transcriptions.Request.Create.Provider? = nil,
        responseFormat: OpenRouterContracts1.Audio.Transcriptions.Request.Create.ResponseFormat? = nil,
        sessionId: String? = nil,
        temperature: Double? = nil,
        timestampGranularities: [OpenRouterContracts1.Audio.Transcriptions.Request.Create.TimestampGranularities]? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.STTResponse {
        try await self.contract.audio.transcriptions.create(
            OpenRouterContracts1.Audio.Transcriptions.Request.Create(
                inputAudio: inputAudio,
                model: model,
                diarize: diarize,
                keyterms: keyterms,
                language: language,
                prompt: prompt,
                provider: provider,
                responseFormat: responseFormat,
                sessionId: sessionId,
                temperature: temperature,
                timestampGranularities: timestampGranularities,
                trace: trace,
                user: user
            )
        )
    }
}
