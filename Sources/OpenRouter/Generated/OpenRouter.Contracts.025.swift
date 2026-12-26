public import Coder
public import IETF_RFC_3986
public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Batches: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var batches: OpenRouter.Path.Batches { .init(contract: contract) }
}

extension OpenRouter.Path.Batches {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        status: [OpenRouterContracts1.Batches.Request.ListQuery.Status]? = nil,
        createdAfter: OpenRouter.BatchListTimestampForm? = nil,
        createdBefore: OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.BatchListResponse {
        try await self.contract.batches.list(OpenRouterContracts1.Batches.Request.ListQuery(limit: limit, after: after, status: status, createdAfter: createdAfter, createdBefore: createdBefore))
    }

    public func create(
        endpoint: OpenRouterContracts1.Batches.Request.Create.Endpoint,
        model: String,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        input: OpenRouter.BatchInputReference? = nil,
        provider: OpenRouter.BatchProviderPreferences? = nil,
        requests: [OpenRouterContracts1.Batches.Request.Create.Requests]? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.BatchObject {
        try await self.contract.batches.create(
            OpenRouterContracts1.Batches.Request.Create(endpoint: endpoint, model: model, callbackUrl: callbackUrl, input: input, provider: provider, requests: requests)
        )
    }
}
