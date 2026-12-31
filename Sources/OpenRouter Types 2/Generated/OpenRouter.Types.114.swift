public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentReasoning: Hashable, Sendable, JSON.Coded {
        public let deadline: OpenRouter.PersistentReasoning.Deadline

        public init() {
            self.deadline = ._24H
        }

        private init(deadline: OpenRouter.PersistentReasoning.Deadline) {
            self.deadline = deadline
        }
    }
}

extension OpenRouter.PersistentReasoning.Deadline {
    public var description: String { rawValue }
}

extension OpenRouter.PersistentReasoning {
    public enum Deadline: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}
