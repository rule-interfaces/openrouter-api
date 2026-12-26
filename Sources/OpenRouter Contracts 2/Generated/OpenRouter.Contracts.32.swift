public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Key: Key.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Key.Reply.Get
        }
    }
}

extension OpenRouterContracts2.Key: HTTP.Interface {}

extension OpenRouterContracts2.Key.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/key"
    }
}

extension OpenRouterContracts2.Key {
    public enum Reply {}
}

extension OpenRouterContracts2.Key.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts2.Key.Reply.Get.Data

        public init(data: OpenRouterContracts2.Key.Reply.Get.Data) {
            self.data = data
        }
    }
}

extension OpenRouterContracts2.Key.Reply.Get.Data.AllowedDataRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "europe": .europe
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .europe: "europe"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Key.Reply.Get.Data {
    public enum AllowedDataRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouterContracts2.Key.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var interval: String
        public var note: String
        public var requests: Int64

        public init(interval: String, note: String, requests: Int64) {
            self.interval = interval
            self.note = note
            self.requests = requests
        }
    }
}

extension OpenRouterContracts2.Key.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var allowedDataRegions: [OpenRouterContracts2.Key.Reply.Get.Data.AllowedDataRegions]
        public var budgets: [OpenRouter.KeyBudget]
        public var byokUsage: Double
        public var byokUsageDaily: Double
        public var byokUsageMonthly: Double
        public var byokUsageWeekly: Double
        public var freeModelDailyRequests: OpenRouter.FreeModelDailyRequests
        public var includeByokInLimit: Bool
        public var isFreeTier: Bool
        public var isManagementKey: Bool
        public var isProvisioningKey: Bool
        public var label: String
        public var rateLimit: OpenRouterContracts2.Key.Reply.Get.Data.RateLimit
        public var usage: Double
        public var usageDaily: Double
        public var usageMonthly: Double
        public var usageWeekly: Double
        public var creatorUserId: String?
        public var dataPolicy: OpenRouter.KeyDataPolicy?
        public var effectiveBudget: OpenRouter.KeyBudget?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Double?
        public var limitRemaining: Double?
        public var limitReset: String?
        public var organizationId: String?
        public var workspaceId: String?

        public init(
            allowedDataRegions: [OpenRouterContracts2.Key.Reply.Get.Data.AllowedDataRegions],
            budgets: [OpenRouter.KeyBudget],
            byokUsage: Double,
            byokUsageDaily: Double,
            byokUsageMonthly: Double,
            byokUsageWeekly: Double,
            freeModelDailyRequests: OpenRouter.FreeModelDailyRequests,
            includeByokInLimit: Bool,
            isFreeTier: Bool,
            isManagementKey: Bool,
            isProvisioningKey: Bool,
            label: String,
            rateLimit: OpenRouterContracts2.Key.Reply.Get.Data.RateLimit,
            usage: Double,
            usageDaily: Double,
            usageMonthly: Double,
            usageWeekly: Double,
            creatorUserId: String? = nil,
            dataPolicy: OpenRouter.KeyDataPolicy? = nil,
            effectiveBudget: OpenRouter.KeyBudget? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Double? = nil,
            limitRemaining: Double? = nil,
            limitReset: String? = nil,
            organizationId: String? = nil,
            workspaceId: String? = nil
        ) {
            self.allowedDataRegions = allowedDataRegions
            self.budgets = budgets
            self.byokUsage = byokUsage
            self.byokUsageDaily = byokUsageDaily
            self.byokUsageMonthly = byokUsageMonthly
            self.byokUsageWeekly = byokUsageWeekly
            self.freeModelDailyRequests = freeModelDailyRequests
            self.includeByokInLimit = includeByokInLimit
            self.isFreeTier = isFreeTier
            self.isManagementKey = isManagementKey
            self.isProvisioningKey = isProvisioningKey
            self.label = label
            self.rateLimit = rateLimit
            self.usage = usage
            self.usageDaily = usageDaily
            self.usageMonthly = usageMonthly
            self.usageWeekly = usageWeekly
            self.creatorUserId = creatorUserId
            self.dataPolicy = dataPolicy
            self.effectiveBudget = effectiveBudget
            self.expiresAt = expiresAt
            self.limit = limit
            self.limitRemaining = limitRemaining
            self.limitReset = limitReset
            self.organizationId = organizationId
            self.workspaceId = workspaceId
        }
    }
}
