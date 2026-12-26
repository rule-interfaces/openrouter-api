public import Byte
public import HTTP
public import HTTP_Router_Stream
public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.Audio {
    public struct Speech: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Audio {
    public var speech: OpenRouter.Path.Audio.Speech { .init(contract: contract) }
}

extension OpenRouter.Path.Audio.Speech {
    public func create(
        input: OpenRouter.SpeechInput,
        model: String,
        inputReferences: [OpenRouter.SpeechInputReference]? = nil,
        instructions: String? = nil,
        outputDelivery: OpenRouterContracts1.Audio.Speech.Request.Create.OutputDelivery? = nil,
        provider: OpenRouterContracts1.Audio.Speech.Request.Create.Provider? = nil,
        responseFormat: OpenRouterContracts1.Audio.Speech.Request.Create.ResponseFormat? = nil,
        separateTracks: Bool? = nil,
        sessionId: String? = nil,
        speed: Double? = nil,
        timestampGranularities: [OpenRouterContracts1.Audio.Speech.Request.Create.TimestampGranularities]? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil,
        voice: String? = nil
    ) async throws(OpenRouter.Failure) -> [Byte] {
        try await self.contract.audio.speech.create(
            OpenRouterContracts1.Audio.Speech.Request.Create(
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
                timestampGranularities: timestampGranularities,
                trace: trace,
                user: user,
                voice: voice
            )
        )
    }

    public func createStream(
        input: OpenRouter.SpeechInput,
        model: String,
        inputReferences: [OpenRouter.SpeechInputReference]? = nil,
        instructions: String? = nil,
        outputDelivery: OpenRouterContracts1.Audio.Speech.Request.Create.OutputDelivery? = nil,
        provider: OpenRouterContracts1.Audio.Speech.Request.Create.Provider? = nil,
        responseFormat: OpenRouterContracts1.Audio.Speech.Request.Create.ResponseFormat? = nil,
        separateTracks: Bool? = nil,
        sessionId: String? = nil,
        speed: Double? = nil,
        timestampGranularities: [OpenRouterContracts1.Audio.Speech.Request.Create.TimestampGranularities]? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil,
        voice: String? = nil
    ) async throws(OpenRouter.Failure) -> HTTP.Stream<OpenRouter.SpeechStreamEvent, OpenRouter.Failure> {
        try await self.contract.audio.speech.createStream(
            OpenRouterContracts1.Audio.Speech.Request.Create(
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
                timestampGranularities: timestampGranularities,
                trace: trace,
                user: user,
                voice: voice
            )
        )
    }
}
