public import HTTP
public import HTTP_Router_Stream
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct Images: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var images: OpenRouter.Path.Images { .init(contract: contract) }
}

extension OpenRouter.Path.Images {
    public func create(
        model: String,
        aspectRatio: OpenRouterContracts2.Images.Request.Create.AspectRatio? = nil,
        background: OpenRouterContracts2.Images.Request.Create.Background? = nil,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        imageEditDetails: [OpenRouter.ImageEditDetail]? = nil,
        inputReferences: [OpenRouter.ContentPartImage]? = nil,
        markup: OpenRouterContracts2.Images.Request.Create.Markup? = nil,
        n: Int64? = nil,
        outputCompression: Int64? = nil,
        outputFormat: OpenRouterContracts2.Images.Request.Create.OutputFormat? = nil,
        prompt: String? = nil,
        provider: OpenRouter.ImageGenerationProviderPreferences? = nil,
        quality: OpenRouterContracts2.Images.Request.Create.Quality? = nil,
        resolution: OpenRouterContracts2.Images.Request.Create.Resolution? = nil,
        responseFormat: OpenRouterContracts2.Images.Request.Create.ResponseFormat? = nil,
        seed: Int64? = nil,
        sessionId: String? = nil,
        size: String? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ImageGenerationResponse {
        try await self.contract.images.create(
            OpenRouterContracts2.Images.Request.Create(
                model: model,
                aspectRatio: aspectRatio,
                background: background,
                frameCount: frameCount,
                frameDurationMs: frameDurationMs,
                imageEditDetails: imageEditDetails,
                inputReferences: inputReferences,
                markup: markup,
                n: n,
                outputCompression: outputCompression,
                outputFormat: outputFormat,
                prompt: prompt,
                provider: provider,
                quality: quality,
                resolution: resolution,
                responseFormat: responseFormat,
                seed: seed,
                sessionId: sessionId,
                size: size,
                trace: trace,
                user: user
            )
        )
    }

    public func createStream(
        model: String,
        aspectRatio: OpenRouterContracts2.Images.Request.Create.AspectRatio? = nil,
        background: OpenRouterContracts2.Images.Request.Create.Background? = nil,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        imageEditDetails: [OpenRouter.ImageEditDetail]? = nil,
        inputReferences: [OpenRouter.ContentPartImage]? = nil,
        markup: OpenRouterContracts2.Images.Request.Create.Markup? = nil,
        n: Int64? = nil,
        outputCompression: Int64? = nil,
        outputFormat: OpenRouterContracts2.Images.Request.Create.OutputFormat? = nil,
        prompt: String? = nil,
        provider: OpenRouter.ImageGenerationProviderPreferences? = nil,
        quality: OpenRouterContracts2.Images.Request.Create.Quality? = nil,
        resolution: OpenRouterContracts2.Images.Request.Create.Resolution? = nil,
        responseFormat: OpenRouterContracts2.Images.Request.Create.ResponseFormat? = nil,
        seed: Int64? = nil,
        sessionId: String? = nil,
        size: String? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> HTTP.Stream<OpenRouter.ImageStreamEvent, OpenRouter.Failure> {
        try await self.contract.images.createStream(
            OpenRouterContracts2.Images.Request.Create(
                model: model,
                aspectRatio: aspectRatio,
                background: background,
                frameCount: frameCount,
                frameDurationMs: frameDurationMs,
                imageEditDetails: imageEditDetails,
                inputReferences: inputReferences,
                markup: markup,
                n: n,
                outputCompression: outputCompression,
                outputFormat: outputFormat,
                prompt: prompt,
                provider: provider,
                quality: quality,
                resolution: resolution,
                responseFormat: responseFormat,
                seed: seed,
                sessionId: sessionId,
                size: size,
                trace: trace,
                user: user
            )
        )
    }
}
