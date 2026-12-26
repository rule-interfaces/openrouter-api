public import HTTP
public import HTTP_Router_Stream
public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Responses: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var responses: OpenRouter.Path.Responses { .init(contract: contract) }
}

extension OpenRouter.Path.Responses {
    public func create(
        _ headers: OpenRouterContracts3.Responses.Request.CreateHeaders,
        _ request: OpenRouterContracts3.Responses.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.OpenResponsesResult {
        try await self.contract.responses.create(headers, request)
    }

    public func createStream(
        _ headers: OpenRouterContracts3.Responses.Request.CreateHeaders,
        _ request: OpenRouterContracts3.Responses.Request.Create
    ) async throws(OpenRouter.Failure) -> HTTP.Stream<OpenRouter.StreamEvents, OpenRouter.Failure> {
        try await self.contract.responses.createStream(headers, request)
    }
}
