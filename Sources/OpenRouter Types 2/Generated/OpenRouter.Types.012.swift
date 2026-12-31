public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheOptions: Hashable, Sendable, JSON.Coded {
        public var mode: OpenRouter.PromptCacheOptions.Mode?
        public var ttl: String?

        public init(mode: OpenRouter.PromptCacheOptions.Mode? = nil, ttl: String? = nil) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenRouter.PromptCacheOptions.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "explicit": .explicit
            case "implicit": .implicit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .explicit: "explicit"
        case .implicit: "implicit"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PromptCacheOptions {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case explicit
        case implicit
        case other(String)
    }
}
