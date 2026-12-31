public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.PrivateEndpoint

        public init(data: OpenRouter.PrivateEndpoint) {
            self.data = data
        }
    }
}
