public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsesContextManagement: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var compactThreshold: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(type: String, compactThreshold: Int64? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.compactThreshold = compactThreshold
            self.additional = additional
        }
    }
}
