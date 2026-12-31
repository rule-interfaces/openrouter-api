public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseHealingPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.ResponseHealingPlugin.Id
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
            self.id = .responseHealing
        }

        private init(id: OpenRouter.ResponseHealingPlugin.Id, enabled: Bool?) {
            self.id = id
            self.enabled = enabled
        }
    }
}

extension OpenRouter.ResponseHealingPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.ResponseHealingPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseHealing = "response-healing"
    }
}
