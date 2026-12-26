public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesFallbackParam: Hashable, Sendable, JSON.Coded {
        public var model: String
        @Rest
        public var additional: [String: JSON]

        public init(model: String, additional: [String: JSON] = [:]) {
            self.model = model
            self.additional = additional
        }
    }
}
