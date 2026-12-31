public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseReasoningConfig: Hashable, Sendable, JSON.Coded {
        public var context: OpenRouter.BaseReasoningConfig.Context?
        public var effort: OpenRouter.BaseReasoningConfig.Effort?
        public var experimental: OpenRouter.ExperimentalReasoning?
        public var mode: OpenRouter.BaseReasoningConfig.Mode?
        public var summary: OpenRouter.BaseReasoningConfig.Summary?

        public init(
            context: OpenRouter.BaseReasoningConfig.Context? = nil,
            effort: OpenRouter.BaseReasoningConfig.Effort? = nil,
            experimental: OpenRouter.ExperimentalReasoning? = nil,
            mode: OpenRouter.BaseReasoningConfig.Mode? = nil,
            summary: OpenRouter.BaseReasoningConfig.Summary? = nil
        ) {
            self.context = context
            self.effort = effort
            self.experimental = experimental
            self.mode = mode
            self.summary = summary
        }
    }
}

extension OpenRouter.BaseReasoningConfig.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "all_turns": .allTurns
            case "current_turn": .currentTurn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .allTurns: "all_turns"
        case .currentTurn: "current_turn"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BaseReasoningConfig.Effort {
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

extension OpenRouter.BaseReasoningConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BaseReasoningConfig.Summary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BaseReasoningConfig {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case allTurns
        case currentTurn
        case other(String)
    }
}

extension OpenRouter.BaseReasoningConfig {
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

extension OpenRouter.BaseReasoningConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case pro
        case other(String)
    }
}

extension OpenRouter.BaseReasoningConfig {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}
