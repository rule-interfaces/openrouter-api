public import Coder
public import IETF_RFC_9562
public import JSON
public import OpenRouter_Contracts_3
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.Presets {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let slug: String
    }
}

extension OpenRouter.Path.Presets {
    public func callAsFunction(_ slug: String) -> OpenRouter.Path.Presets.Item { .init(contract: contract, slug: slug) }
}

extension OpenRouter.Path.Presets.Item {
    public func get(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse {
        try await self.contract.presets.get(slug: self.slug, OpenRouterContracts3.Presets.Request.GetQuery(workspaceId: workspaceId))
    }

    public func delete(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse {
        try await self.contract.presets.delete(slug: self.slug, OpenRouterContracts3.Presets.Request.DeleteQuery(workspaceId: workspaceId))
    }

    public func createFromMessages(
        model: String,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
        compaction: OpenRouter.AnthropicOnDemandCompaction? = nil,
        contextManagement: OpenRouterContracts3.Presets.Request.CreateFromMessages.ContextManagement? = nil,
        deferredTools: OpenRouter.DeferredToolsControl? = nil,
        fallbacks: [OpenRouter.MessagesFallbackParam]? = nil,
        maxTokens: Int64? = nil,
        mcpServers: [OpenRouter.MessagesMcpServer]? = nil,
        messages: [OpenRouter.MessagesMessageParam]? = nil,
        metadata: OpenRouterContracts3.Presets.Request.CreateFromMessages.Metadata? = nil,
        models: [String]? = nil,
        outputConfig: OpenRouter.MessagesOutputConfig? = nil,
        plugins: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Plugins]? = nil,
        provider: OpenRouter.ProviderPreferences? = nil,
        route: OpenRouterContracts3.Presets.Request.CreateFromMessages.Route? = nil,
        safeguards: [OpenRouter.AnthropicSafeguard]? = nil,
        serviceTier: String? = nil,
        sessionId: String? = nil,
        speed: OpenRouterContracts3.Presets.Request.CreateFromMessages.Speed? = nil,
        stopSequences: [String]? = nil,
        stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
        stream: Bool? = nil,
        system: OpenRouterContracts3.Presets.Request.CreateFromMessages.System? = nil,
        temperature: Double? = nil,
        thinking: OpenRouterContracts3.Presets.Request.CreateFromMessages.Thinking? = nil,
        toolChoice: OpenRouterContracts3.Presets.Request.CreateFromMessages.ToolChoice? = nil,
        tools: [OpenRouterContracts3.Presets.Request.CreateFromMessages.Tools]? = nil,
        topK: Int64? = nil,
        topP: Double? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreatePresetFromInferenceResponse {
        try await self.contract.presets.createFromMessages(
            slug: self.slug,
            OpenRouterContracts3.Presets.Request.CreateFromMessagesQuery(workspaceId: workspaceId),
            OpenRouterContracts3.Presets.Request.CreateFromMessages(
                model: model,
                cacheControl: cacheControl,
                compaction: compaction,
                contextManagement: contextManagement,
                deferredTools: deferredTools,
                fallbacks: fallbacks,
                maxTokens: maxTokens,
                mcpServers: mcpServers,
                messages: messages,
                metadata: metadata,
                models: models,
                outputConfig: outputConfig,
                plugins: plugins,
                provider: provider,
                route: route,
                safeguards: safeguards,
                serviceTier: serviceTier,
                sessionId: sessionId,
                speed: speed,
                stopSequences: stopSequences,
                stopServerToolsWhen: stopServerToolsWhen,
                stream: stream,
                system: system,
                temperature: temperature,
                thinking: thinking,
                toolChoice: toolChoice,
                tools: tools,
                topK: topK,
                topP: topP,
                trace: trace,
                user: user
            )
        )
    }

    public func createFromResponses(
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accessPrograms: OpenRouterContracts3.Presets.Request.CreateFromResponses.AccessPrograms? = nil,
        background: Bool? = nil,
        cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
        contextManagement: [OpenRouter.ResponsesContextManagement]? = nil,
        debug: OpenRouter.ChatDebugOptions? = nil,
        deferredTools: OpenRouter.DeferredToolsControl? = nil,
        frequencyPenalty: Double? = nil,
        imageConfig: [String: OpenRouterContracts3.Presets.Request.CreateFromResponses.ImageConfig]? = nil,
        include: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Include]? = nil,
        input: OpenRouter.Inputs? = nil,
        instructions: String? = nil,
        maxOutputTokens: Int64? = nil,
        maxToolCalls: Int64? = nil,
        metadata: [String: String]? = nil,
        modalities: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Modalities]? = nil,
        model: String? = nil,
        models: [String]? = nil,
        parallelToolCalls: Bool? = nil,
        plugins: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Plugins]? = nil,
        presencePenalty: Double? = nil,
        previousResponseId: JSON? = nil,
        prompt: OpenRouter.StoredPromptTemplate? = nil,
        promptCacheKey: String? = nil,
        promptCacheOptions: OpenRouter.PromptCacheOptions? = nil,
        provider: OpenRouter.ProviderPreferences? = nil,
        reasoning: OpenRouterContracts3.Presets.Request.CreateFromResponses.Reasoning? = nil,
        route: OpenRouterContracts3.Presets.Request.CreateFromResponses.Route? = nil,
        safetyIdentifier: String? = nil,
        serviceTier: OpenRouterContracts3.Presets.Request.CreateFromResponses.ServiceTier? = nil,
        sessionId: String? = nil,
        stop: OpenRouterContracts3.Presets.Request.CreateFromResponses.Stop? = nil,
        stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
        stream: Bool? = nil,
        temperature: Double? = nil,
        text: OpenRouter.TextExtendedConfig? = nil,
        toolChoice: OpenRouter.OpenAIResponsesToolChoice? = nil,
        tools: [OpenRouterContracts3.Presets.Request.CreateFromResponses.Tools]? = nil,
        topK: Int64? = nil,
        topLogprobs: Int64? = nil,
        topP: Double? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        truncation: OpenRouterContracts3.Presets.Request.CreateFromResponses.Truncation? = nil,
        user: String? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreatePresetFromInferenceResponse {
        try await self.contract.presets.createFromResponses(
            slug: self.slug,
            OpenRouterContracts3.Presets.Request.CreateFromResponsesQuery(workspaceId: workspaceId),
            OpenRouterContracts3.Presets.Request.CreateFromResponses(
                accessPrograms: accessPrograms,
                background: background,
                cacheControl: cacheControl,
                contextManagement: contextManagement,
                debug: debug,
                deferredTools: deferredTools,
                frequencyPenalty: frequencyPenalty,
                imageConfig: imageConfig,
                include: include,
                input: input,
                instructions: instructions,
                maxOutputTokens: maxOutputTokens,
                maxToolCalls: maxToolCalls,
                metadata: metadata,
                modalities: modalities,
                model: model,
                models: models,
                parallelToolCalls: parallelToolCalls,
                plugins: plugins,
                presencePenalty: presencePenalty,
                previousResponseId: previousResponseId,
                prompt: prompt,
                promptCacheKey: promptCacheKey,
                promptCacheOptions: promptCacheOptions,
                provider: provider,
                reasoning: reasoning,
                route: route,
                safetyIdentifier: safetyIdentifier,
                serviceTier: serviceTier,
                sessionId: sessionId,
                stop: stop,
                stopServerToolsWhen: stopServerToolsWhen,
                stream: stream,
                temperature: temperature,
                text: text,
                toolChoice: toolChoice,
                tools: tools,
                topK: topK,
                topLogprobs: topLogprobs,
                topP: topP,
                trace: trace,
                truncation: truncation,
                user: user
            )
        )
    }

    public func restore(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetResponse {
        try await self.contract.presets.restore(slug: self.slug, OpenRouterContracts3.Presets.Request.RestoreQuery(workspaceId: workspaceId))
    }
}
