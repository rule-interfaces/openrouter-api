public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwitchyardRouterPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.SwitchyardRouterPlugin.Id
        public var algorithm: OpenRouter.SwitchyardRouterPlugin.Algorithm?
        public var judgeModel: String?

        public init(algorithm: OpenRouter.SwitchyardRouterPlugin.Algorithm? = nil, judgeModel: String? = nil) {
            self.algorithm = algorithm
            self.judgeModel = judgeModel
            self.id = .switchyardRouter
        }

        private init(id: OpenRouter.SwitchyardRouterPlugin.Id, algorithm: OpenRouter.SwitchyardRouterPlugin.Algorithm?, judgeModel: String?) {
            self.id = id
            self.algorithm = algorithm
            self.judgeModel = judgeModel
        }
    }
}

extension OpenRouter.SwitchyardRouterPlugin.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "capability": .capability
            case "stage": .stage
            case "auto": .auto
            case "random": .random
            case "composite": .composite
            case "passthrough": .passthrough
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capability: "capability"
        case .stage: "stage"
        case .auto: "auto"
        case .random: "random"
        case .composite: "composite"
        case .passthrough: "passthrough"
        case .other(let value): value
        }
    }
}

extension OpenRouter.SwitchyardRouterPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.SwitchyardRouterPlugin {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capability
        case stage
        case auto
        case random
        case composite
        case passthrough
        case other(String)
    }
}

extension OpenRouter.SwitchyardRouterPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case switchyardRouter = "switchyard-router"
    }
}
