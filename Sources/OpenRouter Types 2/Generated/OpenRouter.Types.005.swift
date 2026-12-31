public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.ModerationPlugin.Id

        public init() {
            self.id = .moderation
        }

        private init(id: OpenRouter.ModerationPlugin.Id) {
            self.id = id
        }
    }
}

extension OpenRouter.ModerationPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.ModerationPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case moderation
    }
}
