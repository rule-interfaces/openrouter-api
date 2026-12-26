public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShellServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var engine: OpenRouter.ShellServerToolConfig.Engine?
        public var environment: OpenRouter.ShellServerToolEnvironment?

        public init(engine: OpenRouter.ShellServerToolConfig.Engine? = nil, environment: OpenRouter.ShellServerToolEnvironment? = nil) {
            self.engine = engine
            self.environment = environment
        }
    }
}

extension OpenRouter.ShellServerToolConfig.Engine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "openrouter": .openrouter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .openrouter: "openrouter"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ShellServerToolConfig {
    public enum Engine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case openrouter
        case other(String)
    }
}
