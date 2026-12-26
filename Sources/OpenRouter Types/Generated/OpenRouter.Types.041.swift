public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderRoutingConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ProviderRoutingConfig

        public init(data: OpenRouter.ProviderRoutingConfig) {
            self.data = data
        }
    }
}
