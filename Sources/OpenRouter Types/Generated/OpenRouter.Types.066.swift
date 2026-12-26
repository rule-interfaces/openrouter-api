public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BashServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var engine: OpenRouter.BashServerToolConfig.Engine?
        public var environment: OpenRouter.BashServerToolEnvironment?

        public init(engine: OpenRouter.BashServerToolConfig.Engine? = nil, environment: OpenRouter.BashServerToolEnvironment? = nil) {
            self.engine = engine
            self.environment = environment
        }
    }
}

extension OpenRouter.BashServerToolConfig.Engine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "native": .native
            case "openrouter": .openrouter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .native: "native"
        case .openrouter: "openrouter"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BashServerToolConfig {
    public enum Engine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case native
        case openrouter
        case other(String)
    }
}
