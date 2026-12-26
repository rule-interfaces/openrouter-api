public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentRuleRecord: Hashable, Sendable, JSON.Coded {
        public var applicable: Bool
        public var broken: Bool
        public var probability: Double?

        public init(applicable: Bool, broken: Bool, probability: Double? = nil) {
            self.applicable = applicable
            self.broken = broken
            self.probability = probability
        }
    }
}
