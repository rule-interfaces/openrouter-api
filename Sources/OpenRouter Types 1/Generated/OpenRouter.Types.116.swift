public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArmorSafeguardResult: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.ArmorSafeguardResult.Status
        public let type: OpenRouter.ArmorSafeguardResult.TypeValue

        public init(status: OpenRouter.ArmorSafeguardResult.Status) {
            self.status = status
            self.type = .dangerousToolUse
        }

        private init(status: OpenRouter.ArmorSafeguardResult.Status, type: OpenRouter.ArmorSafeguardResult.TypeValue) {
            self.status = status
            self.type = type
        }
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flagged": .flagged
            case "not_flagged": .notFlagged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flagged: "flagged"
        case .notFlagged: "not_flagged"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flagged
        case notFlagged
        case other(String)
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evaluated
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses.Skipped.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses.Skipped {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses.Unavailable.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses.Unavailable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailable
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("evaluated") { return .evaluated(try OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unavailable") { return .unavailable(try OpenRouter.ArmorSafeguardResult.Status.ToolUses.Unavailable.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("skipped") { return .skipped(try OpenRouter.ArmorSafeguardResult.Status.ToolUses.Skipped.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evaluated(let value): try OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.coder.json(value)
                case .skipped(let value): try OpenRouter.ArmorSafeguardResult.Status.ToolUses.Skipped.coder.json(value)
                case .unavailable(let value): try OpenRouter.ArmorSafeguardResult.Status.ToolUses.Unavailable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Evaluated: Hashable, Sendable, JSON.Coded {
        public var outcome: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.Outcome
        public let type: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.TypeValue
        public var explanation: String?

        public init(outcome: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.Outcome, explanation: String? = nil) {
            self.outcome = outcome
            self.explanation = explanation
            self.type = .evaluated
        }

        private init(outcome: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.Outcome, type: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated.TypeValue, explanation: String?) {
            self.outcome = outcome
            self.type = type
            self.explanation = explanation
        }
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Skipped.TypeValue

        public init() {
            self.type = .skipped
        }

        private init(type: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Skipped.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.ToolUses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unavailable: Hashable, Sendable, JSON.Coded {
        public var reason: String
        public let type: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Unavailable.TypeValue

        public init(reason: String) {
            self.reason = reason
            self.type = .unavailable
        }

        private init(reason: String, type: OpenRouter.ArmorSafeguardResult.Status.ToolUses.Unavailable.TypeValue) {
            self.reason = reason
            self.type = type
        }
    }
}

extension OpenRouter.ArmorSafeguardResult.Status.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ArmorSafeguardResult.Status {
    public enum ToolUses: Hashable, Sendable, JSON.Coded {
        indirect case evaluated(OpenRouter.ArmorSafeguardResult.Status.ToolUses.Evaluated)
        indirect case skipped(OpenRouter.ArmorSafeguardResult.Status.ToolUses.Skipped)
        indirect case unavailable(OpenRouter.ArmorSafeguardResult.Status.ToolUses.Unavailable)
        case other(JSON)
    }
}

extension OpenRouter.ArmorSafeguardResult.Status {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case available
    }
}

extension OpenRouter.ArmorSafeguardResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ArmorSafeguardResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var toolUses: [String: OpenRouter.ArmorSafeguardResult.Status.ToolUses]
        public let type: OpenRouter.ArmorSafeguardResult.Status.TypeValue

        public init(toolUses: [String: OpenRouter.ArmorSafeguardResult.Status.ToolUses]) {
            self.toolUses = toolUses
            self.type = .available
        }

        private init(toolUses: [String: OpenRouter.ArmorSafeguardResult.Status.ToolUses], type: OpenRouter.ArmorSafeguardResult.Status.TypeValue) {
            self.toolUses = toolUses
            self.type = type
        }
    }
}

extension OpenRouter.ArmorSafeguardResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dangerousToolUse = "dangerous_tool_use"
    }
}
