public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolUseDetails: Hashable, Sendable, JSON.Coded {
        public var toolCallsExecuted: Int64?
        public var toolCallsRequested: Int64?
        public var webFetchRequests: Int64?
        public var webSearchRequests: Int64?

        public init(toolCallsExecuted: Int64? = nil, toolCallsRequested: Int64? = nil, webFetchRequests: Int64? = nil, webSearchRequests: Int64? = nil) {
            self.toolCallsExecuted = toolCallsExecuted
            self.toolCallsRequested = toolCallsRequested
            self.webFetchRequests = webFetchRequests
            self.webSearchRequests = webSearchRequests
        }
    }
}
