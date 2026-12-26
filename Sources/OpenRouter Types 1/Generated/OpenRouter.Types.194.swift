public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeferredCustomSearch: Hashable, Sendable, JSON.Coded {
        public var resultKey: String
        public var toolId: String
        public let type: OpenRouter.DeferredCustomSearch.TypeValue
        public var maxResults: Int64?

        public init(resultKey: String, toolId: String, maxResults: Int64? = nil) {
            self.resultKey = resultKey
            self.toolId = toolId
            self.maxResults = maxResults
            self.type = .custom
        }

        private init(resultKey: String, toolId: String, type: OpenRouter.DeferredCustomSearch.TypeValue, maxResults: Int64?) {
            self.resultKey = resultKey
            self.toolId = toolId
            self.type = type
            self.maxResults = maxResults
        }
    }
}

extension OpenRouter.DeferredCustomSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DeferredCustomSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
