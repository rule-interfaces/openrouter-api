public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskClassificationMacroCategory: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var label: String
        public var tokenShare: Double
        public var usageShare: Double

        public init(key: String, label: String, tokenShare: Double, usageShare: Double) {
            self.key = key
            self.label = label
            self.tokenShare = tokenShare
            self.usageShare = usageShare
        }
    }
}
