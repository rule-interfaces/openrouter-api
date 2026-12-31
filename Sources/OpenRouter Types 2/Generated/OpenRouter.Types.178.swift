public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouterAttempt: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var provider: String
        public var status: Int64

        public init(model: String, provider: String, status: Int64) {
            self.model = model
            self.provider = provider
            self.status = status
        }
    }
}
