public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointInfo: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var provider: String
        public var selected: Bool

        public init(model: String, provider: String, selected: Bool) {
            self.model = model
            self.provider = provider
            self.selected = selected
        }
    }
}
