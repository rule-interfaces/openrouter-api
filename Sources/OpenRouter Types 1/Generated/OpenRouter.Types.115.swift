public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatDynamicServerTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var parameters: JSON?

        public init(type: String, parameters: JSON? = nil) {
            self.type = type
            self.parameters = parameters
        }
    }
}
