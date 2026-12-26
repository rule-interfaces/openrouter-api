public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextExtendedConfig: Hashable, Sendable, JSON.Coded {
        public var format: OpenRouter.Formats?
        public var verbosity: OpenRouter.TextExtendedConfig.Verbosity?

        public init(format: OpenRouter.Formats? = nil, verbosity: OpenRouter.TextExtendedConfig.Verbosity? = nil) {
            self.format = format
            self.verbosity = verbosity
        }
    }
}

extension OpenRouter.TextExtendedConfig.Verbosity {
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

extension OpenRouter.TextExtendedConfig {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}
