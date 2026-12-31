public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetObservabilityDestinationResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ObservabilityDestination

        public init(data: OpenRouter.ObservabilityDestination) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateObservabilityDestinationResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ObservabilityDestination

        public init(data: OpenRouter.ObservabilityDestination) {
            self.data = data
        }
    }
}
