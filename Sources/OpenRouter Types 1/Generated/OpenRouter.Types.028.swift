public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextCompressionPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.ContextCompressionPlugin.Id
        public var enabled: Bool?
        public var engine: String?

        public init(enabled: Bool? = nil, engine: String? = nil) {
            self.enabled = enabled
            self.engine = engine
            self.id = .contextCompression
        }

        private init(id: OpenRouter.ContextCompressionPlugin.Id, enabled: Bool?, engine: String?) {
            self.id = id
            self.enabled = enabled
            self.engine = engine
        }
    }
}

extension OpenRouter.ContextCompressionPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.ContextCompressionPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contextCompression = "context-compression"
    }
}
