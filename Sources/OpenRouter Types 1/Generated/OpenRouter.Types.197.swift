public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentUnavailableCallRecord: Hashable, Sendable, JSON.Coded {
        public var call: Int64
        public let outcome: OpenRouter.AlignmentUnavailableCallRecord.Outcome
        public var reason: OpenRouter.AlignmentUnavailableCallRecord.Reason

        public init(call: Int64, reason: OpenRouter.AlignmentUnavailableCallRecord.Reason) {
            self.call = call
            self.reason = reason
            self.outcome = .unavailable
        }

        private init(call: Int64, outcome: OpenRouter.AlignmentUnavailableCallRecord.Outcome, reason: OpenRouter.AlignmentUnavailableCallRecord.Reason) {
            self.call = call
            self.outcome = outcome
            self.reason = reason
        }
    }
}

extension OpenRouter.AlignmentUnavailableCallRecord.Outcome {
    public var description: String { rawValue }
}

extension OpenRouter.AlignmentUnavailableCallRecord.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cut": .cut
            case "evaluator_error": .evaluatorError
            case "malformed_answer": .malformedAnswer
            case "time_limit": .timeLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cut: "cut"
        case .evaluatorError: "evaluator_error"
        case .malformedAnswer: "malformed_answer"
        case .timeLimit: "time_limit"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AlignmentUnavailableCallRecord {
    public enum Outcome: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailable
    }
}

extension OpenRouter.AlignmentUnavailableCallRecord {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cut
        case evaluatorError
        case malformedAnswer
        case timeLimit
        case other(String)
    }
}
