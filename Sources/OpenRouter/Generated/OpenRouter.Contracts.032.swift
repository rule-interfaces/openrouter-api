public import HTTP
public import HTTP_Router_Stream
public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Chat {
    public struct Completions: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Chat {
    public var completions: OpenRouter.Path.Chat.Completions { .init(contract: contract) }
}

extension OpenRouter.Path.Chat.Completions {
    public func create(
        _ headers: OpenRouterContracts1.Chat.Completions.Request.CreateHeaders,
        _ request: OpenRouterContracts1.Chat.Completions.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.ChatResult {
        try await self.contract.chat.completions.create(headers, request)
    }

    public func createStream(
        _ headers: OpenRouterContracts1.Chat.Completions.Request.CreateHeaders,
        _ request: OpenRouterContracts1.Chat.Completions.Request.Create
    ) async throws(OpenRouter.Failure) -> HTTP.Stream<OpenRouter.ChatStreamChunk, OpenRouter.Failure> {
        try await self.contract.chat.completions.createStream(headers, request)
    }
}
