public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicSafeguard: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var classifierContext: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(type: String, classifierContext: JSON? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.classifierContext = classifierContext
            self.additional = additional
        }
    }
}
