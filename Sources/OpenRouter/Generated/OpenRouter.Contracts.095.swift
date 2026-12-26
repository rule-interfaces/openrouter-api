public import HTTP
public import HTTP_Router_Stream
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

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
        _ headers: OpenRouterContracts2.Messages.Request.CreateHeaders,
        _ request: OpenRouterContracts2.Messages.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.MessagesResult {
        try await self.contract.messages.create(headers, request)
    }

    public func createStream(
        _ headers: OpenRouterContracts2.Messages.Request.CreateHeaders,
        _ request: OpenRouterContracts2.Messages.Request.Create
    ) async throws(OpenRouter.Failure) -> HTTP.Stream<OpenRouter.MessagesStreamingResponse, OpenRouter.Failure> {
        try await self.contract.messages.createStream(headers, request)
    }
}
