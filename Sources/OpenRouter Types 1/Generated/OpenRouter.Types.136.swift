public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicMessageOutputConfig: Hashable, Sendable, JSON.Coded {
        public var effort: OpenRouter.AnthropicMessageOutputConfig.Effort?

        public init(effort: OpenRouter.AnthropicMessageOutputConfig.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenRouter.AnthropicMessageOutputConfig.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicMessageOutputConfig {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}
