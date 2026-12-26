public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicSafeguardResult: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.AnthropicSafeguardResult.Status
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(status: OpenRouter.AnthropicSafeguardResult.Status, type: String, additional: [String: JSON] = [:]) {
            self.status = status
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouter.AnthropicSafeguardResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}
