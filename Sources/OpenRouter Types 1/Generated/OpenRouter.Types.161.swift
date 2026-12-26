public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var engine: OpenRouter.ApplyPatchServerToolConfig.Engine?

        public init(engine: OpenRouter.ApplyPatchServerToolConfig.Engine? = nil) {
            self.engine = engine
        }
    }
}

extension OpenRouter.ApplyPatchServerToolConfig.Engine {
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

extension OpenRouter.ApplyPatchServerToolConfig {
    public enum Engine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case native
        case openrouter
        case other(String)
    }
}
