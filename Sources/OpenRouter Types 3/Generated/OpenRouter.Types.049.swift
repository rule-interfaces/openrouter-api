public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedPrivateEndpointResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ManagedPrivateEndpoint

        public init(data: OpenRouter.ManagedPrivateEndpoint) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProviderRoutingConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ProviderRoutingConfigSummary]

        public init(data: [OpenRouter.ProviderRoutingConfigSummary]) {
            self.data = data
        }
    }
}
