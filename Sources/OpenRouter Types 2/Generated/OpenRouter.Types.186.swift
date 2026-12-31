public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelReasoning: Hashable, Sendable, JSON.Coded {
        public var mandatory: Bool
        public var defaultEffort: OpenRouter.ModelReasoning.DefaultEffort?
        public var defaultEnabled: Bool?
        public var persistent: Bool?
        public var supportedEfforts: [OpenRouter.ModelReasoning.SupportedEfforts?]?
        public var supportsMaxTokens: Bool?

        public init(
            mandatory: Bool,
            defaultEffort: OpenRouter.ModelReasoning.DefaultEffort? = nil,
            defaultEnabled: Bool? = nil,
            persistent: Bool? = nil,
            supportedEfforts: [OpenRouter.ModelReasoning.SupportedEfforts?]? = nil,
            supportsMaxTokens: Bool? = nil
        ) {
            self.mandatory = mandatory
            self.defaultEffort = defaultEffort
            self.defaultEnabled = defaultEnabled
            self.persistent = persistent
            self.supportedEfforts = supportedEfforts
            self.supportsMaxTokens = supportsMaxTokens
        }
    }
}

extension OpenRouter.ModelReasoning.DefaultEffort {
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

extension OpenRouter.ModelReasoning.SupportedEfforts {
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

extension OpenRouter.ModelReasoning {
    public enum DefaultEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension OpenRouter.ModelReasoning {
    public enum SupportedEfforts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
