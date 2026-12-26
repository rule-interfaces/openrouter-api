public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatDebugOptions: Hashable, Sendable, JSON.Coded {
        public var echoUpstreamBody: Bool?

        public init(echoUpstreamBody: Bool? = nil) {
            self.echoUpstreamBody = echoUpstreamBody
        }
    }
}
