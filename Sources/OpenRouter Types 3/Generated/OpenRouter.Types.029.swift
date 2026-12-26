public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGuardrailResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.CreateGuardrailResponse.Data

        public init(data: OpenRouter.CreateGuardrailResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.CreateGuardrailResponse.Data.AllowedDataRegions {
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

extension OpenRouter.CreateGuardrailResponse.Data.ResetInterval {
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

extension OpenRouter.CreateGuardrailResponse.Data {
    public enum AllowedDataRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouter.CreateGuardrailResponse.Data {
    public enum ResetInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension OpenRouter.CreateGuardrailResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var includeByokInBudgets: Bool
        public var name: String
        public var allowProvisionalProviders: Bool?
        public var allowSafetyRetentionGoogle: Bool?
        public var allowSafetyRetentionOpenai: Bool?
        public var allowSafetyRetentionOther: Bool?
        public var allowedDataRegions: [OpenRouter.CreateGuardrailResponse.Data.AllowedDataRegions]?
        public var allowedModels: [String]?
        public var allowedProviders: [String]?
        public var contentFilterBuiltins: [OpenRouter.ContentFilterBuiltinEntry]?
        public var contentFilters: [OpenRouter.ContentFilterReadEntry]?
        public var description: String?
        public var enableFreeModelPublication: Bool?
        public var enableFreeModelTraining: Bool?
        public var enablePaidModelTraining: Bool?
        public var enforceFirstPartyHarnessModels: Bool?
        public var enforceVerifiedZdr: Bool?
        public var enforceZdr: Bool?
        public var enforceZdrAnthropic: Bool?
        public var enforceZdrGoogle: Bool?
        public var enforceZdrOpenai: Bool?
        public var enforceZdrOther: Bool?
        public var enforceZdrXai: Bool?
        public var ignoredModels: [String]?
        public var ignoredProviders: [String]?
        public var limitUsd: Double?
        public var resetInterval: OpenRouter.CreateGuardrailResponse.Data.ResetInterval?
        public var updatedAt: String?
        public var workspaceId: String?

        public init(
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            includeByokInBudgets: Bool,
            name: String,
            allowProvisionalProviders: Bool? = nil,
            allowSafetyRetentionGoogle: Bool? = nil,
            allowSafetyRetentionOpenai: Bool? = nil,
            allowSafetyRetentionOther: Bool? = nil,
            allowedDataRegions: [OpenRouter.CreateGuardrailResponse.Data.AllowedDataRegions]? = nil,
            allowedModels: [String]? = nil,
            allowedProviders: [String]? = nil,
            contentFilterBuiltins: [OpenRouter.ContentFilterBuiltinEntry]? = nil,
            contentFilters: [OpenRouter.ContentFilterReadEntry]? = nil,
            description: String? = nil,
            enableFreeModelPublication: Bool? = nil,
            enableFreeModelTraining: Bool? = nil,
            enablePaidModelTraining: Bool? = nil,
            enforceFirstPartyHarnessModels: Bool? = nil,
            enforceVerifiedZdr: Bool? = nil,
            enforceZdr: Bool? = nil,
            enforceZdrAnthropic: Bool? = nil,
            enforceZdrGoogle: Bool? = nil,
            enforceZdrOpenai: Bool? = nil,
            enforceZdrOther: Bool? = nil,
            enforceZdrXai: Bool? = nil,
            ignoredModels: [String]? = nil,
            ignoredProviders: [String]? = nil,
            limitUsd: Double? = nil,
            resetInterval: OpenRouter.CreateGuardrailResponse.Data.ResetInterval? = nil,
            updatedAt: String? = nil,
            workspaceId: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.includeByokInBudgets = includeByokInBudgets
            self.name = name
            self.allowProvisionalProviders = allowProvisionalProviders
            self.allowSafetyRetentionGoogle = allowSafetyRetentionGoogle
            self.allowSafetyRetentionOpenai = allowSafetyRetentionOpenai
            self.allowSafetyRetentionOther = allowSafetyRetentionOther
            self.allowedDataRegions = allowedDataRegions
            self.allowedModels = allowedModels
            self.allowedProviders = allowedProviders
            self.contentFilterBuiltins = contentFilterBuiltins
            self.contentFilters = contentFilters
            self.description = description
            self.enableFreeModelPublication = enableFreeModelPublication
            self.enableFreeModelTraining = enableFreeModelTraining
            self.enablePaidModelTraining = enablePaidModelTraining
            self.enforceFirstPartyHarnessModels = enforceFirstPartyHarnessModels
            self.enforceVerifiedZdr = enforceVerifiedZdr
            self.enforceZdr = enforceZdr
            self.enforceZdrAnthropic = enforceZdrAnthropic
            self.enforceZdrGoogle = enforceZdrGoogle
            self.enforceZdrOpenai = enforceZdrOpenai
            self.enforceZdrOther = enforceZdrOther
            self.enforceZdrXai = enforceZdrXai
            self.ignoredModels = ignoredModels
            self.ignoredProviders = ignoredProviders
            self.limitUsd = limitUsd
            self.resetInterval = resetInterval
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
        }
    }
}
