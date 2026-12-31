public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointValidation: Hashable, Sendable, JSON.Coded {
        public var checks: [OpenRouter.PrivateEndpointCheck]
        public var passed: Bool
        public var parameters: [OpenRouter.PrivateEndpointParameterCheck]?

        public init(checks: [OpenRouter.PrivateEndpointCheck], passed: Bool, parameters: [OpenRouter.PrivateEndpointParameterCheck]? = nil) {
            self.checks = checks
            self.passed = passed
            self.parameters = parameters
        }
    }
}
