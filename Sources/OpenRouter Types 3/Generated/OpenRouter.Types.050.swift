public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListShadowRuleTargetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ListShadowRuleTargetsResponse.Data

        public init(data: OpenRouter.ListShadowRuleTargetsResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.ListShadowRuleTargetsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var byokKeys: [OpenRouter.ShadowRuleByokKeyTarget]
        public var endpoints: [OpenRouter.ShadowRuleEndpointTarget]

        public init(byokKeys: [OpenRouter.ShadowRuleByokKeyTarget], endpoints: [OpenRouter.ShadowRuleEndpointTarget]) {
            self.byokKeys = byokKeys
            self.endpoints = endpoints
        }
    }
}
