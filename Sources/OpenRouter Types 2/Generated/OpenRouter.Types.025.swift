public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityFilterRuleGroup: Hashable, Sendable, JSON.Coded {
        public var rules: [OpenRouter.ObservabilityFilterRuleGroup.Rules]
        public var logic: OpenRouter.ObservabilityFilterRuleGroup.Logic?

        public init(rules: [OpenRouter.ObservabilityFilterRuleGroup.Rules], logic: OpenRouter.ObservabilityFilterRuleGroup.Logic? = nil) {
            self.rules = rules
            self.logic = logic
        }
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup.Logic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup.Rules.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "model": .model
            case "provider": .provider
            case "session_id": .sessionId
            case "user_id": .userId
            case "api_key_name": .apiKeyName
            case "finish_reason": .finishReason
            case "zdr_enforced": .zdrEnforced
            case "storage_restricted": .storageRestricted
            case "storage_restriction_reasons": .storageRestrictionReasons
            case "input": .input
            case "output": .output
            case "total_cost": .totalCost
            case "total_tokens": .totalTokens
            case "prompt_tokens": .promptTokens
            case "completion_tokens": .completionTokens
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .model: "model"
        case .provider: "provider"
        case .sessionId: "session_id"
        case .userId: "user_id"
        case .apiKeyName: "api_key_name"
        case .finishReason: "finish_reason"
        case .zdrEnforced: "zdr_enforced"
        case .storageRestricted: "storage_restricted"
        case .storageRestrictionReasons: "storage_restriction_reasons"
        case .input: "input"
        case .output: "output"
        case .totalCost: "total_cost"
        case .totalTokens: "total_tokens"
        case .promptTokens: "prompt_tokens"
        case .completionTokens: "completion_tokens"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup.Rules.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "not_equals": .notEquals
            case "contains": .contains
            case "not_contains": .notContains
            case "regex": .regex
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            case "gt": .gt
            case "lt": .lt
            case "gte": .gte
            case "lte": .lte
            case "exists": .exists
            case "not_exists": .notExists
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .notEquals: "not_equals"
        case .contains: "contains"
        case .notContains: "not_contains"
        case .regex: "regex"
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .gt: "gt"
        case .lt: "lt"
        case .gte: "gte"
        case .lte: "lte"
        case .exists: "exists"
        case .notExists: "not_exists"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup.Rules.Value {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup.Rules {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case model
        case provider
        case sessionId
        case userId
        case apiKeyName
        case finishReason
        case zdrEnforced
        case storageRestricted
        case storageRestrictionReasons
        case input
        case output
        case totalCost
        case totalTokens
        case promptTokens
        case completionTokens
        case other(String)
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup.Rules {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case notEquals
        case contains
        case notContains
        case regex
        case startsWith
        case endsWith
        case gt
        case lt
        case gte
        case lte
        case exists
        case notExists
        case other(String)
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup.Rules {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup {
    public enum Logic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension OpenRouter.ObservabilityFilterRuleGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var field: OpenRouter.ObservabilityFilterRuleGroup.Rules.Field
        public var `operator`: OpenRouter.ObservabilityFilterRuleGroup.Rules.Operator
        public var value: OpenRouter.ObservabilityFilterRuleGroup.Rules.Value?

        public init(
            field: OpenRouter.ObservabilityFilterRuleGroup.Rules.Field,
            operator: OpenRouter.ObservabilityFilterRuleGroup.Rules.Operator,
            value: OpenRouter.ObservabilityFilterRuleGroup.Rules.Value? = nil
        ) {
            self.field = field
            self.`operator` = `operator`
            self.value = value
        }
    }
}
