public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ORAnthropicServerToolUsage: Hashable, Sendable, JSON.Coded {
        public var webFetchRequests: Int64
        public var webSearchRequests: Int64
        public var toolCallsExecuted: Int64?
        public var toolCallsRequested: Int64?

        public init(webFetchRequests: Int64, webSearchRequests: Int64, toolCallsExecuted: Int64? = nil, toolCallsRequested: Int64? = nil) {
            self.webFetchRequests = webFetchRequests
            self.webSearchRequests = webSearchRequests
            self.toolCallsExecuted = toolCallsExecuted
            self.toolCallsRequested = toolCallsRequested
        }
    }
}
