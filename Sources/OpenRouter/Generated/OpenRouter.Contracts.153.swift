public import Coder
public import IETF_RFC_3986
public import OpenRouter_Contracts_3
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path {
    public struct Videos: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var videos: OpenRouter.Path.Videos { .init(contract: contract) }
}

extension OpenRouter.Path.Videos {
    public func create(
        model: String,
        aspectRatio: OpenRouterContracts3.Videos.Request.Create.AspectRatio? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        creativity: Int64? = nil,
        duration: Int64? = nil,
        frameImages: [OpenRouter.FrameImage]? = nil,
        generateAudio: Bool? = nil,
        inputReferences: [OpenRouter.InputReference]? = nil,
        previousJobId: String? = nil,
        prompt: String? = nil,
        provider: OpenRouterContracts3.Videos.Request.Create.Provider? = nil,
        quality: OpenRouterContracts3.Videos.Request.Create.Quality? = nil,
        resolution: OpenRouterContracts3.Videos.Request.Create.Resolution? = nil,
        seed: Int64? = nil,
        sessionId: String? = nil,
        size: String? = nil,
        task: OpenRouterContracts3.Videos.Request.Create.Task? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        upscaleFactor: Double? = nil,
        user: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.VideoGenerationResponse {
        try await self.contract.videos.create(
            OpenRouterContracts3.Videos.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            OpenRouterContracts3.Videos.Request.Create(
                model: model,
                aspectRatio: aspectRatio,
                callbackUrl: callbackUrl,
                creativity: creativity,
                duration: duration,
                frameImages: frameImages,
                generateAudio: generateAudio,
                inputReferences: inputReferences,
                previousJobId: previousJobId,
                prompt: prompt,
                provider: provider,
                quality: quality,
                resolution: resolution,
                seed: seed,
                sessionId: sessionId,
                size: size,
                task: task,
                trace: trace,
                upscaleFactor: upscaleFactor,
                user: user
            )
        )
    }
}
