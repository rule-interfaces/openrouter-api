public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDeadlineItem: Hashable, Sendable, JSON.Coded {
        public var deadline: String
        public var id: String
        public var reason: OpenRouter.ReasoningDeadlineItem.Reason
        public let type: OpenRouter.ReasoningDeadlineItem.TypeValue

        public init(deadline: String, id: String, reason: OpenRouter.ReasoningDeadlineItem.Reason) {
            self.deadline = deadline
            self.id = id
            self.reason = reason
            self.type = .reasoningDeadline
        }

        private init(deadline: String, id: String, reason: OpenRouter.ReasoningDeadlineItem.Reason, type: OpenRouter.ReasoningDeadlineItem.TypeValue) {
            self.deadline = deadline
            self.id = id
            self.reason = reason
            self.type = type
        }
    }
}

extension OpenRouter.ReasoningDeadlineItem.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "activated": .activated
            case "turn_start": .turnStart
            case "updated": .updated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activated: "activated"
        case .turnStart: "turn_start"
        case .updated: "updated"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ReasoningDeadlineItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningDeadlineItem {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case turnStart
        case updated
        case other(String)
    }
}

extension OpenRouter.ReasoningDeadlineItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningDeadline = "reasoning_deadline"
    }
}
