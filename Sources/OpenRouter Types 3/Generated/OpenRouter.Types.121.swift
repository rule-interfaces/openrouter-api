public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointsMetadata: Hashable, Sendable, JSON.Coded {
        public var available: [OpenRouter.EndpointInfo]
        public var total: Int64

        public init(available: [OpenRouter.EndpointInfo], total: Int64) {
            self.available = available
            self.total = total
        }
    }
}
