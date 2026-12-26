public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: OpenRouter.IncompleteDetails.Reason?

        public init(reason: OpenRouter.IncompleteDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension OpenRouter.IncompleteDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max_output_tokens": .maxOutputTokens
            case "reasoning_deadline_exceeded": .reasoningDeadlineExceeded
            case "content_filter": .contentFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maxOutputTokens: "max_output_tokens"
        case .reasoningDeadlineExceeded: "reasoning_deadline_exceeded"
        case .contentFilter: "content_filter"
        case .other(let value): value
        }
    }
}

extension OpenRouter.IncompleteDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxOutputTokens
        case reasoningDeadlineExceeded
        case contentFilter
        case other(String)
    }
}
