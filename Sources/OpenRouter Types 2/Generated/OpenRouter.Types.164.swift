public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceBudget: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var limitUsd: Double
        public var updatedAt: String
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resetInterval: OpenRouter.WorkspaceBudget.ResetInterval?

        public init(
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            limitUsd: Double,
            updatedAt: String,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resetInterval: OpenRouter.WorkspaceBudget.ResetInterval? = nil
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

extension OpenRouter.WorkspaceBudget.ResetInterval {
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

extension OpenRouter.WorkspaceBudget {
    public enum ResetInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}
