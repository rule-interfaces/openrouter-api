public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskClassificationModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var tagTokenShare: Double
        public var tagUsageShare: Double

        public init(id: String, tagTokenShare: Double, tagUsageShare: Double) {
            self.id = id
            self.tagTokenShare = tagTokenShare
            self.tagUsageShare = tagUsageShare
        }
    }
}
