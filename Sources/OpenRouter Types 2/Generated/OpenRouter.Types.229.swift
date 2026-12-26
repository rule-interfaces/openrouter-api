public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolNativeSupport: Hashable, Sendable, JSON.Coded {
        public var endpointCount: Int64
        public var modelCount: Int64

        public init(endpointCount: Int64, modelCount: Int64) {
            self.endpointCount = endpointCount
            self.modelCount = modelCount
        }
    }
}
