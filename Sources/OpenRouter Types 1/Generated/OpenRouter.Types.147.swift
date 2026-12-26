public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicInputTransformation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String?
        public var reason: String?
        @Rest
        public var additional: [String: JSON]

        public init(type: String, path: String? = nil, reason: String? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.path = path
            self.reason = reason
            self.additional = additional
        }
    }
}
