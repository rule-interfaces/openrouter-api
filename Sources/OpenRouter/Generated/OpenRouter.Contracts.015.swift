public import OpenRouter_Contracts_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.Audio.Speech {
    public struct Jobs: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Audio.Speech {
    public var jobs: OpenRouter.Path.Audio.Speech.Jobs { .init(contract: contract) }
}

extension OpenRouter.Path.Audio.Speech.Jobs {
    public func create(
        input: OpenRouter.SpeechInput,
        model: String,
        inputReferences: [OpenRouter.SpeechInputReference]? = nil,
        instructions: String? = nil,
        outputDelivery: OpenRouterContracts1.Audio.Speech.Jobs.Request.Create.OutputDelivery? = nil,
        provider: OpenRouterContracts1.Audio.Speech.Jobs.Request.Create.Provider? = nil,
        responseFormat: OpenRouterContracts1.Audio.Speech.Jobs.Request.Create.ResponseFormat? = nil,
        separateTracks: Bool? = nil,
        sessionId: String? = nil,
        speed: Double? = nil,
        streamFormat: OpenRouterContracts1.Audio.Speech.Jobs.Request.Create.StreamFormat? = nil,
        timestampGranularities: [OpenRouterContracts1.Audio.Speech.Jobs.Request.Create.TimestampGranularities]? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil,
        voice: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.SpeechGenerationJobResponse {
        try await self.contract.audio.speech.jobs.create(
            OpenRouterContracts1.Audio.Speech.Jobs.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            OpenRouterContracts1.Audio.Speech.Jobs.Request.Create(
                input: input,
                model: model,
                inputReferences: inputReferences,
                instructions: instructions,
                outputDelivery: outputDelivery,
                provider: provider,
                responseFormat: responseFormat,
                separateTracks: separateTracks,
                sessionId: sessionId,
                speed: speed,
                streamFormat: streamFormat,
                timestampGranularities: timestampGranularities,
                trace: trace,
                user: user,
                voice: voice
            )
        )
    }
}
