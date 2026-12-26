public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicServerToolUsage: Hashable, Sendable, JSON.Coded {
        public var webFetchRequests: Int64
        public var webSearchRequests: Int64

        public init(webFetchRequests: Int64, webSearchRequests: Int64) {
            self.webFetchRequests = webFetchRequests
            self.webSearchRequests = webSearchRequests
        }
    }
}
