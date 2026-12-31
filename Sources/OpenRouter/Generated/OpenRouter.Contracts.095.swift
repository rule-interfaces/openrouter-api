public import HTTP
public import HTTP_Router_Interface
public import OpenRouter_Contracts_2
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path {
    public struct Messages: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var messages: OpenRouter.Path.Messages { .init(contract: contract) }
}

extension OpenRouter.Path.Messages {
    public func create(
        model: String,
        cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
        compaction: OpenRouter.AnthropicOnDemandCompaction? = nil,
        contextManagement: OpenRouterContracts2.Messages.Request.Create.ContextManagement? = nil,
        deferredTools: OpenRouter.DeferredToolsControl? = nil,
        fallbacks: [OpenRouter.MessagesFallbackParam]? = nil,
        maxTokens: Int64? = nil,
        mcpServers: [OpenRouter.MessagesMcpServer]? = nil,
        messages: [OpenRouter.MessagesMessageParam]? = nil,
        metadata: OpenRouterContracts2.Messages.Request.Create.Metadata? = nil,
        models: [String]? = nil,
        outputConfig: OpenRouter.MessagesOutputConfig? = nil,
        plugins: [OpenRouterContracts2.Messages.Request.Create.Plugins]? = nil,
        provider: OpenRouter.ProviderPreferences? = nil,
        route: OpenRouterContracts2.Messages.Request.Create.Route? = nil,
        safeguards: [OpenRouter.AnthropicSafeguard]? = nil,
        serviceTier: String? = nil,
        sessionId: String? = nil,
        speed: OpenRouterContracts2.Messages.Request.Create.Speed? = nil,
        stopSequences: [String]? = nil,
        stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
        system: OpenRouterContracts2.Messages.Request.Create.System? = nil,
        temperature: Double? = nil,
        thinking: OpenRouterContracts2.Messages.Request.Create.Thinking? = nil,
        toolChoice: OpenRouterContracts2.Messages.Request.Create.ToolChoice? = nil,
        tools: [OpenRouterContracts2.Messages.Request.Create.Tools]? = nil,
        topK: Int64? = nil,
        topP: Double? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil,
        xOpenRouterMetadata: OpenRouterContracts2.Messages.Request.CreateHeaders.Values.XOpenRouterMetadata? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.MessagesResult {
        try await self.contract.messages.create(
            OpenRouterContracts2.Messages.Request.CreateHeaders(xOpenRouterMetadata: xOpenRouterMetadata),
            OpenRouterContracts2.Messages.Request.Create(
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

    public func createStream(
        model: String,
        cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
        compaction: OpenRouter.AnthropicOnDemandCompaction? = nil,
        contextManagement: OpenRouterContracts2.Messages.Request.Create.ContextManagement? = nil,
        deferredTools: OpenRouter.DeferredToolsControl? = nil,
        fallbacks: [OpenRouter.MessagesFallbackParam]? = nil,
        maxTokens: Int64? = nil,
        mcpServers: [OpenRouter.MessagesMcpServer]? = nil,
        messages: [OpenRouter.MessagesMessageParam]? = nil,
        metadata: OpenRouterContracts2.Messages.Request.Create.Metadata? = nil,
        models: [String]? = nil,
        outputConfig: OpenRouter.MessagesOutputConfig? = nil,
        plugins: [OpenRouterContracts2.Messages.Request.Create.Plugins]? = nil,
        provider: OpenRouter.ProviderPreferences? = nil,
        route: OpenRouterContracts2.Messages.Request.Create.Route? = nil,
        safeguards: [OpenRouter.AnthropicSafeguard]? = nil,
        serviceTier: String? = nil,
        sessionId: String? = nil,
        speed: OpenRouterContracts2.Messages.Request.Create.Speed? = nil,
        stopSequences: [String]? = nil,
        stopServerToolsWhen: [OpenRouter.StopServerToolsWhenCondition]? = nil,
        system: OpenRouterContracts2.Messages.Request.Create.System? = nil,
        temperature: Double? = nil,
        thinking: OpenRouterContracts2.Messages.Request.Create.Thinking? = nil,
        toolChoice: OpenRouterContracts2.Messages.Request.Create.ToolChoice? = nil,
        tools: [OpenRouterContracts2.Messages.Request.Create.Tools]? = nil,
        topK: Int64? = nil,
        topP: Double? = nil,
        trace: OpenRouter.TraceConfig? = nil,
        user: String? = nil,
        xOpenRouterMetadata: OpenRouterContracts2.Messages.Request.CreateHeaders.Values.XOpenRouterMetadata? = nil
    ) async throws(OpenRouter.Failure) -> HTTP.Stream<OpenRouter.MessagesStreamingResponse, OpenRouter.Failure> {
        try await self.contract.messages.createStream(
            OpenRouterContracts2.Messages.Request.CreateHeaders(xOpenRouterMetadata: xOpenRouterMetadata),
            OpenRouterContracts2.Messages.Request.Create(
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
}
