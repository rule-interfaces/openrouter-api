public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchModelsServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var maxResults: Int64?

        public init(maxResults: Int64? = nil) {
            self.maxResults = maxResults
        }
    }
}
