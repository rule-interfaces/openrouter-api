public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubagentReasoning: Hashable, Sendable, JSON.Coded {
        public var effort: OpenRouter.SubagentReasoning.Effort?
        public var maxTokens: Int64?

        public init(effort: OpenRouter.SubagentReasoning.Effort? = nil, maxTokens: Int64? = nil) {
            self.effort = effort
            self.maxTokens = maxTokens
        }
    }
}

extension OpenRouter.SubagentReasoning.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max": .max
            case "xhigh": .xhigh
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "minimal": .minimal
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "max"
        case .xhigh: "xhigh"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .minimal: "minimal"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenRouter.SubagentReasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case xhigh
        case high
        case medium
        case low
        case minimal
        case none
        case other(String)
    }
}
