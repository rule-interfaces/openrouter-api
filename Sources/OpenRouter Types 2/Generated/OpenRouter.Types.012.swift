public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JevRouterPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.JevRouterPlugin.Id
        public var allowedModels: [String]?
        public var costTier: String?
        public var excludedModels: [String]?
        public var models: [String]?

        public init(allowedModels: [String]? = nil, costTier: String? = nil, excludedModels: [String]? = nil, models: [String]? = nil) {
            self.allowedModels = allowedModels
            self.costTier = costTier
            self.excludedModels = excludedModels
            self.models = models
            self.id = .jevRouter
        }

        private init(id: OpenRouter.JevRouterPlugin.Id, allowedModels: [String]?, costTier: String?, excludedModels: [String]?, models: [String]?) {
            self.id = id
            self.allowedModels = allowedModels
            self.costTier = costTier
            self.excludedModels = excludedModels
            self.models = models
        }
    }
}

extension OpenRouter.JevRouterPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.JevRouterPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jevRouter = "jev-router"
    }
}
