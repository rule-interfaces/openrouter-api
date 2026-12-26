public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubagentNestedTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var parameters: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(type: String, parameters: JSON? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.parameters = parameters
            self.additional = additional
        }
    }
}
