public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointParameterCheck: Hashable, Sendable, JSON.Coded {
        public var parameter: String
        public var supported: Bool

        public init(parameter: String, supported: Bool) {
            self.parameter = parameter
            self.supported = supported
        }
    }
}
