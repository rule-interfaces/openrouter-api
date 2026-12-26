public import OpenRouter_Types_1

extension OpenRouter {
    public struct Path: Sendable {
        package let contract: OpenRouterContracts.API

        public init(_ api: OpenRouterContracts.API) { contract = api }
    }
}
