public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheOptionsEcho: Hashable, Sendable, JSON.Coded {
        public let mode: OpenRouter.PromptCacheOptionsEcho.Mode
        public var ttl: String?

        public init(ttl: String? = nil) {
            self.ttl = ttl
            self.mode = .explicit
        }

        private init(mode: OpenRouter.PromptCacheOptionsEcho.Mode, ttl: String?) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenRouter.PromptCacheOptionsEcho.Mode {
    public var description: String { rawValue }
}

extension OpenRouter.PromptCacheOptionsEcho {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case explicit
    }
}
