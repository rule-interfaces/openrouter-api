public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchInputReference: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}
