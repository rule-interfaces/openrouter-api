public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListObservabilityDestinationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ObservabilityDestination]
        public var totalCount: Int64

        public init(data: [OpenRouter.ObservabilityDestination], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateObservabilityDestinationResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ObservabilityDestination

        public init(data: OpenRouter.ObservabilityDestination) {
            self.data = data
        }
    }
}
