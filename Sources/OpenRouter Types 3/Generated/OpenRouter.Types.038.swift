public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityFilterRulesConfigNullable: Hashable, Sendable, JSON.Coded {
        public var groups: [OpenRouter.ObservabilityFilterRuleGroup]
        public var enabled: Bool?

        public init(groups: [OpenRouter.ObservabilityFilterRuleGroup], enabled: Bool? = nil) {
            self.groups = groups
            self.enabled = enabled
        }
    }
}
