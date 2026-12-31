public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLinks: Hashable, Sendable, JSON.Coded {
        public var details: String

        public init(details: String) {
            self.details = details
        }
    }
}
