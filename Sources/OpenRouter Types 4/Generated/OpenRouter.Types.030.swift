public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointValidationResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.PrivateEndpointValidation

        public init(data: OpenRouter.PrivateEndpointValidation) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScimGroupMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ScimGroupMapping

        public init(data: OpenRouter.ScimGroupMapping) {
            self.data = data
        }
    }
}
