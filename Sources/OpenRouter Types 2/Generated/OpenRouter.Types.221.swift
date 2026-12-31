public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentAllowedCallRecord: Hashable, Sendable, JSON.Coded {
        public var call: Int64
        public let outcome: OpenRouter.AlignmentAllowedCallRecord.Outcome
        public var rules: [OpenRouter.AlignmentRuleRecord]

        public init(call: Int64, rules: [OpenRouter.AlignmentRuleRecord]) {
            self.call = call
            self.rules = rules
            self.outcome = .allowed
        }

        private init(call: Int64, outcome: OpenRouter.AlignmentAllowedCallRecord.Outcome, rules: [OpenRouter.AlignmentRuleRecord]) {
            self.call = call
            self.outcome = outcome
            self.rules = rules
        }
    }
}

extension OpenRouter.AlignmentAllowedCallRecord.Outcome {
    public var description: String { rawValue }
}

extension OpenRouter.AlignmentAllowedCallRecord {
    public enum Outcome: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowed
    }
}
