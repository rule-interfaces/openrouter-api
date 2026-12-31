public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_3
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.Presets.Item.Chat {
    public struct Completions: Sendable {
        package let contract: OpenRouterContracts.API
        package let slug: String
    }
}

extension OpenRouter.Path.Presets.Item.Chat {
    public var completions: OpenRouter.Path.Presets.Item.Chat.Completions { .init(contract: contract, slug: slug) }
}

extension OpenRouter.Path.Presets.Item.Chat.Completions {
    public func create(
        messages: [OpenRouter.ChatMessages],
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
        debug: OpenRouter.ChatDebugOptions? = nil,
        deferredTools: OpenRouter.DeferredToolsControl? = nil,
        frequencyPenalty: Double? = nil,
        imageConfig: [String: OpenRouterContracts3.Presets.Chat.Completions.Request.Create.ImageConfig]? = nil,
        logitBias: [String: Double]? = nil,
        logprobs: Bool? = nil,
        maxCompletionTokens: Int64? = nil,
        maxTokens: Int64? = nil,
        metadata: [String: String]? = nil,
        minP: Double? = nil,
        modalities: [OpenRouterContracts3.Presets.Chat.Completions.Request.Create.Modalities]? = nil,
        model: String? = nil,
        models: [String]? = nil,
        parallelToolCalls: Bool? = nil,
        plugins: [OpenRouterContracts3.Presets.Chat.Completions.Request.Create.Plugins]? = nil,
        prediction: OpenRouter.Prediction? = nil,
        presencePenalty: Double? = nil,
        promptCacheKey: String? = nil,
        promptCacheOptions: OpenRouter.PromptCacheOptions? = nil,
        provider: OpenRouter.ProviderPreferences? = nil,
        reasoning: OpenRouterContracts3.Presets.Chat.Completions.Request.Create.Reasoning? = nil,
        reasoningEffort: OpenRouterContracts3.Presets.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        repetitionPenalty: Double? = nil,
        responseFormat: OpenRouterContracts3.Presets.Chat.Completions.Request.Create.ResponseFormat? = nil,
        route: OpenRouterContracts3.Presets.Chat.Completions.Request.Create.Route? = nil,
        seed: Int64? = nil,
        serviceTier: OpenRouterContracts3.Presets.Chat.Completions.Request.Create.ServiceTier? = nil,
        sessionId: String? = nil,
        stop: OpenRouterContracts3.Presets.Chat.Completions.Request.Create.Stop? = nil,
        stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
        stream: Bool? = nil,
        streamOptions: OpenRouter.ChatStreamOptions? = nil,
        temperature: Double? = nil,
        toolChoice: OpenRouter.ChatToolChoice? = nil,
        tools: [OpenRouter.ChatFunctionTool]? = nil,
        topA: Double? = nil,
        topK: Int64? = nil,
        topLogprobs: Int64? = nil,
        topP: Double? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreatePresetFromInferenceResponse {
        try await self.contract.presets.chat.completions.create(
            slug: self.slug,
            OpenRouterContracts3.Presets.Chat.Completions.Request.CreateQuery(workspaceId: workspaceId),
            OpenRouterContracts3.Presets.Chat.Completions.Request.Create(
                messages: messages,
                cacheControl: cacheControl,
                debug: debug,
                deferredTools: deferredTools,
                frequencyPenalty: frequencyPenalty,
                imageConfig: imageConfig,
                logitBias: logitBias,
                logprobs: logprobs,
                maxCompletionTokens: maxCompletionTokens,
                maxTokens: maxTokens,
                metadata: metadata,
                minP: minP,
                modalities: modalities,
                model: model,
                models: models,
                parallelToolCalls: parallelToolCalls,
                plugins: plugins,
                prediction: prediction,
                presencePenalty: presencePenalty,
                promptCacheKey: promptCacheKey,
                promptCacheOptions: promptCacheOptions,
                provider: provider,
                reasoning: reasoning,
                reasoningEffort: reasoningEffort,
                repetitionPenalty: repetitionPenalty,
                responseFormat: responseFormat,
                route: route,
                seed: seed,
                serviceTier: serviceTier,
                sessionId: sessionId,
                stop: stop,
                stopServerToolsWhen: stopServerToolsWhen,
                stream: stream,
                streamOptions: streamOptions,
                temperature: temperature,
                toolChoice: toolChoice,
                tools: tools,
                topA: topA,
                topK: topK,
                topLogprobs: topLogprobs,
                topP: topP,
                trace: trace,
                user: user
            )
        )
    }
}
