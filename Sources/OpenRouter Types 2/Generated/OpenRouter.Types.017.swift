public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyBudget: Hashable, Sendable, JSON.Coded {
        public var includeByok: Bool
        public var limitUsd: Double
        public var remainingUsd: Double
        public var scope: OpenRouter.KeyBudget.Scope
        public var spendUsd: Double
        public var budgetId: String?
        public var guardrailId: String?
        public var resetInterval: OpenRouter.KeyBudget.ResetInterval?
        public var resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            includeByok: Bool,
            limitUsd: Double,
            remainingUsd: Double,
            scope: OpenRouter.KeyBudget.Scope,
            spendUsd: Double,
            budgetId: String? = nil,
            guardrailId: String? = nil,
            resetInterval: OpenRouter.KeyBudget.ResetInterval? = nil,
            resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.includeByok = includeByok
            self.limitUsd = limitUsd
            self.remainingUsd = remainingUsd
            self.scope = scope
            self.spendUsd = spendUsd
            self.budgetId = budgetId
            self.guardrailId = guardrailId
            self.resetInterval = resetInterval
            self.resetsAt = resetsAt
        }
    }
}

extension OpenRouter.KeyBudget.ResetInterval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension OpenRouter.KeyBudget.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_default_member": .workspaceDefaultMember
            case "workspace_default_key": .workspaceDefaultKey
            case "member": .member
            case "api_key": .apiKey
            case "workspace": .workspace
            case "key_limit": .keyLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceDefaultMember: "workspace_default_member"
        case .workspaceDefaultKey: "workspace_default_key"
        case .member: "member"
        case .apiKey: "api_key"
        case .workspace: "workspace"
        case .keyLimit: "key_limit"
        case .other(let value): value
        }
    }
}

extension OpenRouter.KeyBudget {
    public enum ResetInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension OpenRouter.KeyBudget {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceDefaultMember
        case workspaceDefaultKey
        case member
        case apiKey
        case workspace
        case keyLimit
        case other(String)
    }
}
