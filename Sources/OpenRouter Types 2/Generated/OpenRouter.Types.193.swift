public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopProviderInfo: Hashable, Sendable, JSON.Coded {
        public var isModerated: Bool
        public var contextLength: Int64?
        public var maxCompletionTokens: Int64?

        public init(isModerated: Bool, contextLength: Int64? = nil, maxCompletionTokens: Int64? = nil) {
            self.isModerated = isModerated
            self.contextLength = contextLength
            self.maxCompletionTokens = maxCompletionTokens
        }
    }
}
