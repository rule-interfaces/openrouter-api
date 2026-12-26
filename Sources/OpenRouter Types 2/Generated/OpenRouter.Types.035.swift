public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertWorkspaceBudgetResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.UpsertWorkspaceBudgetResponse.Data
        public var includeByokInBudgets: Bool?

        public init(data: OpenRouter.UpsertWorkspaceBudgetResponse.Data, includeByokInBudgets: Bool? = nil) {
            self.data = data
            self.includeByokInBudgets = includeByokInBudgets
        }
    }
}

extension OpenRouter.UpsertWorkspaceBudgetResponse.Data.ResetInterval {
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

extension OpenRouter.UpsertWorkspaceBudgetResponse.Data {
    public enum ResetInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension OpenRouter.UpsertWorkspaceBudgetResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var limitUsd: Double
        public var updatedAt: String
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resetInterval: OpenRouter.UpsertWorkspaceBudgetResponse.Data.ResetInterval?

        public init(
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            limitUsd: Double,
            updatedAt: String,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resetInterval: OpenRouter.UpsertWorkspaceBudgetResponse.Data.ResetInterval? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.limitUsd = limitUsd
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
            self.resetInterval = resetInterval
        }
    }
}
