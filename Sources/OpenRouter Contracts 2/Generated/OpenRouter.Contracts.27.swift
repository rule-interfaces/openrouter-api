public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Guardrails: Guardrails.Interface, Sendable {
        public protocol Interface {
            var assignments: OpenRouterContracts2.Guardrails.Assignments { get }
            var policies: OpenRouterContracts2.Guardrails.Policies { get }
            func list(_ query: OpenRouterContracts2.Guardrails.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListGuardrailsResponse
            func create(_ request: OpenRouterContracts2.Guardrails.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.CreateGuardrailResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.GetGuardrailResponse
            func update(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: OpenRouterContracts2.Guardrails.Request.Update) async throws(OpenRouter.Failure) -> OpenRouter.UpdateGuardrailResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.DeleteGuardrailResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/guardrails"
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Request.Create.self)
    }
}

extension OpenRouterContracts2.Guardrails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts2.Guardrails.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/guardrails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Request.Update.self)
    }
}

extension OpenRouterContracts2.Guardrails.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/guardrails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts2.Guardrails {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(offset: Int64? = nil, limit: Int64? = nil, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.offset = offset
            self.limit = limit
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var allowProvisionalProviders: Bool?
        public var allowSafetyRetentionGoogle: Bool?
        public var allowSafetyRetentionOpenai: Bool?
        public var allowSafetyRetentionOther: Bool?
        public var allowedDataRegions: [OpenRouterContracts2.Guardrails.Request.Create.AllowedDataRegions]?
        public var allowedModels: [String]?
        public var allowedProviders: [String]?
        public var contentFilterBuiltins: [OpenRouter.ContentFilterBuiltinEntryInput]?
        public var contentFilters: [OpenRouter.ContentFilterEntry]?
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
        public var includeByokInBudgets: Bool?
        public var limitUsd: Double?
        public var resetInterval: OpenRouterContracts2.Guardrails.Request.Create.ResetInterval?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            name: String,
            allowProvisionalProviders: Bool? = nil,
            allowSafetyRetentionGoogle: Bool? = nil,
            allowSafetyRetentionOpenai: Bool? = nil,
            allowSafetyRetentionOther: Bool? = nil,
            allowedDataRegions: [OpenRouterContracts2.Guardrails.Request.Create.AllowedDataRegions]? = nil,
            allowedModels: [String]? = nil,
            allowedProviders: [String]? = nil,
            contentFilterBuiltins: [OpenRouter.ContentFilterBuiltinEntryInput]? = nil,
            contentFilters: [OpenRouter.ContentFilterEntry]? = nil,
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
            includeByokInBudgets: Bool? = nil,
            limitUsd: Double? = nil,
            resetInterval: OpenRouterContracts2.Guardrails.Request.Create.ResetInterval? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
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
            self.includeByokInBudgets = includeByokInBudgets
            self.limitUsd = limitUsd
            self.resetInterval = resetInterval
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowProvisionalProviders: Bool?
        public var allowSafetyRetentionGoogle: Bool?
        public var allowSafetyRetentionOpenai: Bool?
        public var allowSafetyRetentionOther: Bool?
        public var allowedDataRegions: [OpenRouterContracts2.Guardrails.Request.Update.AllowedDataRegions]?
        public var allowedModels: [String]?
        public var allowedProviders: [String]?
        public var contentFilterBuiltins: [OpenRouter.ContentFilterBuiltinEntryInput]?
        public var contentFilters: [OpenRouter.ContentFilterEntry]?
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
        public var includeByokInBudgets: Bool?
        public var limitUsd: Double?
        public var name: String?
        public var resetInterval: OpenRouterContracts2.Guardrails.Request.Update.ResetInterval?

        public init(
            allowProvisionalProviders: Bool? = nil,
            allowSafetyRetentionGoogle: Bool? = nil,
            allowSafetyRetentionOpenai: Bool? = nil,
            allowSafetyRetentionOther: Bool? = nil,
            allowedDataRegions: [OpenRouterContracts2.Guardrails.Request.Update.AllowedDataRegions]? = nil,
            allowedModels: [String]? = nil,
            allowedProviders: [String]? = nil,
            contentFilterBuiltins: [OpenRouter.ContentFilterBuiltinEntryInput]? = nil,
            contentFilters: [OpenRouter.ContentFilterEntry]? = nil,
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
            includeByokInBudgets: Bool? = nil,
            limitUsd: Double? = nil,
            name: String? = nil,
            resetInterval: OpenRouterContracts2.Guardrails.Request.Update.ResetInterval? = nil
        ) {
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
            self.includeByokInBudgets = includeByokInBudgets
            self.limitUsd = limitUsd
            self.name = name
            self.resetInterval = resetInterval
        }
    }
}

extension OpenRouterContracts2.Guardrails.Request.Create.AllowedDataRegions {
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

extension OpenRouterContracts2.Guardrails.Request.Create.ResetInterval {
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

extension OpenRouterContracts2.Guardrails.Request.Create {
    public enum AllowedDataRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouterContracts2.Guardrails.Request.Create {
    public enum ResetInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension OpenRouterContracts2.Guardrails.Request.Update.AllowedDataRegions {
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

extension OpenRouterContracts2.Guardrails.Request.Update.ResetInterval {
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

extension OpenRouterContracts2.Guardrails.Request.Update {
    public enum AllowedDataRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouterContracts2.Guardrails.Request.Update {
    public enum ResetInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}
