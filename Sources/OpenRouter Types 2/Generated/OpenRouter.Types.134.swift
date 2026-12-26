public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsesInputTransformation: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var id: String
        public var reason: String
        public var type: String

        public init(action: String, id: String, reason: String, type: String) {
            self.action = action
            self.id = id
            self.reason = reason
            self.type = type
        }
    }
}
