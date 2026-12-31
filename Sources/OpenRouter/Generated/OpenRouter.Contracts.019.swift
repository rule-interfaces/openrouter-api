public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3986
public import OpenRouter_Contracts_1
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

    public func createMultipart(
        model: String,
        file: HTTP.Body.Multipart.File? = nil,
        diarize: Bool? = nil,
        keyterms: [String]? = nil,
        language: String? = nil,
        prompt: String? = nil,
        provider: String? = nil,
        responseFormat: OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.ResponseFormat? = nil,
        sessionId: String? = nil,
        sourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        temperature: Double? = nil,
        timestampGranularities: [OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart.Values.TimestampGranularities]? = nil,
        trace: String? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.STTResponse {
        try await self.contract.audio.transcriptions.createMultipart(
            OpenRouterContracts1.Audio.Transcriptions.Request.CreateMultipart(
                model: model,
                file: file,
                diarize: diarize,
                keyterms: keyterms,
                language: language,
                prompt: prompt,
                provider: provider,
                responseFormat: responseFormat,
                sessionId: sessionId,
                sourceUrl: sourceUrl,
                temperature: temperature,
                timestampGranularities: timestampGranularities,
                trace: trace,
                user: user
            )
        )
    }
}
