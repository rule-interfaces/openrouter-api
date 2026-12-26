public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskClassificationItem: Hashable, Sendable, JSON.Coded {
        public var categoryTokenShare: Double
        public var categoryUsageShare: Double
        public var displayName: String
        public var macroCategory: String
        public var models: [OpenRouter.TaskClassificationModel]
        public var tag: String
        public var tokenShare: Double
        public var usageShare: Double

        public init(
            categoryTokenShare: Double,
            categoryUsageShare: Double,
            displayName: String,
            macroCategory: String,
            models: [OpenRouter.TaskClassificationModel],
            tag: String,
            tokenShare: Double,
            usageShare: Double
        ) {
            self.categoryTokenShare = categoryTokenShare
            self.categoryUsageShare = categoryUsageShare
            self.displayName = displayName
            self.macroCategory = macroCategory
            self.models = models
            self.tag = tag
            self.tokenShare = tokenShare
            self.usageShare = usageShare
        }
    }
}
