public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpoint: Hashable, Sendable, JSON.Coded {
        public let mode: OpenRouter.PromptCacheBreakpoint.Mode
        public var ttl: String?

        public init(ttl: String? = nil) {
            self.ttl = ttl
            self.mode = .explicit
        }

        private init(mode: OpenRouter.PromptCacheBreakpoint.Mode, ttl: String?) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenRouter.PromptCacheBreakpoint.Mode {
    public var description: String { rawValue }
}

extension OpenRouter.PromptCacheBreakpoint {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case explicit
    }
}
