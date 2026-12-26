public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesOutputConfig: Hashable, Sendable, JSON.Coded {
        public var effort: OpenRouter.MessagesOutputConfig.Effort?
        public var format: OpenRouter.MessagesOutputConfig.Format?
        public var taskBudget: OpenRouter.MessagesOutputConfig.TaskBudget?

        public init(effort: OpenRouter.MessagesOutputConfig.Effort? = nil, format: OpenRouter.MessagesOutputConfig.Format? = nil, taskBudget: OpenRouter.MessagesOutputConfig.TaskBudget? = nil) {
            self.effort = effort
            self.format = format
            self.taskBudget = taskBudget
        }
    }
}

extension OpenRouter.MessagesOutputConfig.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension OpenRouter.MessagesOutputConfig.Format.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesOutputConfig.Format {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}

extension OpenRouter.MessagesOutputConfig.TaskBudget.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesOutputConfig.TaskBudget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokens
    }
}

extension OpenRouter.MessagesOutputConfig {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension OpenRouter.MessagesOutputConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Format: Hashable, Sendable, JSON.Coded {
        public var schema: JSON
        public let type: OpenRouter.MessagesOutputConfig.Format.TypeValue

        public init(schema: JSON) {
            self.schema = schema
            self.type = .jsonSchema
        }

        private init(schema: JSON, type: OpenRouter.MessagesOutputConfig.Format.TypeValue) {
            self.schema = schema
            self.type = type
        }
    }
}

extension OpenRouter.MessagesOutputConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskBudget: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public let type: OpenRouter.MessagesOutputConfig.TaskBudget.TypeValue
        public var remaining: Int64?

        public init(total: Int64, remaining: Int64? = nil) {
            self.total = total
            self.remaining = remaining
            self.type = .tokens
        }

        private init(total: Int64, type: OpenRouter.MessagesOutputConfig.TaskBudget.TypeValue, remaining: Int64?) {
            self.total = total
            self.type = type
            self.remaining = remaining
        }
    }
}
