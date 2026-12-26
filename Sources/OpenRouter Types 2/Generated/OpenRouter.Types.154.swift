public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShadowRuleEndpointTarget: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isDraft: Bool
        public var isPrivate: Bool
        public var model: String
        public var providerName: String
        public var ineligibilityReasons: [OpenRouter.ShadowRuleEndpointTarget.IneligibilityReasons]?
        public var providerRegion: String?
        public var quantization: OpenRouter.ShadowRuleEndpointTarget.Quantization?
        public var serviceTier: OpenRouter.ShadowRuleEndpointTarget.ServiceTier?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isDraft: Bool,
            isPrivate: Bool,
            model: String,
            providerName: String,
            ineligibilityReasons: [OpenRouter.ShadowRuleEndpointTarget.IneligibilityReasons]? = nil,
            providerRegion: String? = nil,
            quantization: OpenRouter.ShadowRuleEndpointTarget.Quantization? = nil,
            serviceTier: OpenRouter.ShadowRuleEndpointTarget.ServiceTier? = nil
        ) {
            self.id = id
            self.isDraft = isDraft
            self.isPrivate = isPrivate
            self.model = model
            self.providerName = providerName
            self.ineligibilityReasons = ineligibilityReasons
            self.providerRegion = providerRegion
            self.quantization = quantization
            self.serviceTier = serviceTier
        }
    }
}

extension OpenRouter.ShadowRuleEndpointTarget.IneligibilityReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provider-not-allowed-by-guardrail": .providerNotAllowedByGuardrail
            case "provider-not-allowed-by-account": .providerNotAllowedByAccount
            case "provider-ignored-by-account": .providerIgnoredByAccount
            case "provider-ignored-by-guardrail": .providerIgnoredByGuardrail
            case "model-ignored-by-guardrail": .modelIgnoredByGuardrail
            case "model-author-not-allowed-by-account": .modelAuthorNotAllowedByAccount
            case "model-author-blocked-by-account": .modelAuthorBlockedByAccount
            case "provisional-provider-not-allowed-by-account": .provisionalProviderNotAllowedByAccount
            case "provisional-provider-not-allowed-by-guardrail": .provisionalProviderNotAllowedByGuardrail
            case "data-region-not-allowed-by-guardrail": .dataRegionNotAllowedByGuardrail
            case "zdr-violation-by-account": .zdrViolationByAccount
            case "zdr-violation-by-guardrail": .zdrViolationByGuardrail
            case "verified-zdr-violation-by-account": .verifiedZdrViolationByAccount
            case "verified-zdr-violation-by-guardrail": .verifiedZdrViolationByGuardrail
            case "free-model-training-violation-by-account": .freeModelTrainingViolationByAccount
            case "free-model-training-violation-by-guardrail": .freeModelTrainingViolationByGuardrail
            case "paid-model-training-violation-by-account": .paidModelTrainingViolationByAccount
            case "paid-model-training-violation-by-guardrail": .paidModelTrainingViolationByGuardrail
            case "free-model-publication-violation-by-account": .freeModelPublicationViolationByAccount
            case "free-model-publication-violation-by-guardrail": .freeModelPublicationViolationByGuardrail
            case "provider-requires-workspace-key": .providerRequiresWorkspaceKey
            case "byok-only-requires-own-key": .byokOnlyRequiresOwnKey
            case "private-endpoint-requires-own-key": .privateEndpointRequiresOwnKey
            case "service-tier-disabled-by-workspace": .serviceTierDisabledByWorkspace
            case "model-not-served-by-required-preset": .modelNotServedByRequiredPreset
            case "approval-required-by-openrouter": .approvalRequiredByOpenrouter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .providerNotAllowedByGuardrail: "provider-not-allowed-by-guardrail"
        case .providerNotAllowedByAccount: "provider-not-allowed-by-account"
        case .providerIgnoredByAccount: "provider-ignored-by-account"
        case .providerIgnoredByGuardrail: "provider-ignored-by-guardrail"
        case .modelIgnoredByGuardrail: "model-ignored-by-guardrail"
        case .modelAuthorNotAllowedByAccount: "model-author-not-allowed-by-account"
        case .modelAuthorBlockedByAccount: "model-author-blocked-by-account"
        case .provisionalProviderNotAllowedByAccount: "provisional-provider-not-allowed-by-account"
        case .provisionalProviderNotAllowedByGuardrail: "provisional-provider-not-allowed-by-guardrail"
        case .dataRegionNotAllowedByGuardrail: "data-region-not-allowed-by-guardrail"
        case .zdrViolationByAccount: "zdr-violation-by-account"
        case .zdrViolationByGuardrail: "zdr-violation-by-guardrail"
        case .verifiedZdrViolationByAccount: "verified-zdr-violation-by-account"
        case .verifiedZdrViolationByGuardrail: "verified-zdr-violation-by-guardrail"
        case .freeModelTrainingViolationByAccount: "free-model-training-violation-by-account"
        case .freeModelTrainingViolationByGuardrail: "free-model-training-violation-by-guardrail"
        case .paidModelTrainingViolationByAccount: "paid-model-training-violation-by-account"
        case .paidModelTrainingViolationByGuardrail: "paid-model-training-violation-by-guardrail"
        case .freeModelPublicationViolationByAccount: "free-model-publication-violation-by-account"
        case .freeModelPublicationViolationByGuardrail: "free-model-publication-violation-by-guardrail"
        case .providerRequiresWorkspaceKey: "provider-requires-workspace-key"
        case .byokOnlyRequiresOwnKey: "byok-only-requires-own-key"
        case .privateEndpointRequiresOwnKey: "private-endpoint-requires-own-key"
        case .serviceTierDisabledByWorkspace: "service-tier-disabled-by-workspace"
        case .modelNotServedByRequiredPreset: "model-not-served-by-required-preset"
        case .approvalRequiredByOpenrouter: "approval-required-by-openrouter"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ShadowRuleEndpointTarget.Quantization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "int4": .int4
            case "int8": .int8
            case "fp4": .fp4
            case "mxfp4": .mxfp4
            case "nvfp4": .nvfp4
            case "fp6": .fp6
            case "fp8": .fp8
            case "mxfp8": .mxfp8
            case "fp16": .fp16
            case "bf16": .bf16
            case "fp32": .fp32
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .int4: "int4"
        case .int8: "int8"
        case .fp4: "fp4"
        case .mxfp4: "mxfp4"
        case .nvfp4: "nvfp4"
        case .fp6: "fp6"
        case .fp8: "fp8"
        case .mxfp8: "mxfp8"
        case .fp16: "fp16"
        case .bf16: "bf16"
        case .fp32: "fp32"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ShadowRuleEndpointTarget.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flex": .flex
            case "priority": .priority
            case "ultrafast": .ultrafast
            case "fast": .fast
            case "turbo": .turbo
            case "highspeed": .highspeed
            case "prime": .prime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flex: "flex"
        case .priority: "priority"
        case .ultrafast: "ultrafast"
        case .fast: "fast"
        case .turbo: "turbo"
        case .highspeed: "highspeed"
        case .prime: "prime"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ShadowRuleEndpointTarget {
    public enum IneligibilityReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case providerNotAllowedByGuardrail
        case providerNotAllowedByAccount
        case providerIgnoredByAccount
        case providerIgnoredByGuardrail
        case modelIgnoredByGuardrail
        case modelAuthorNotAllowedByAccount
        case modelAuthorBlockedByAccount
        case provisionalProviderNotAllowedByAccount
        case provisionalProviderNotAllowedByGuardrail
        case dataRegionNotAllowedByGuardrail
        case zdrViolationByAccount
        case zdrViolationByGuardrail
        case verifiedZdrViolationByAccount
        case verifiedZdrViolationByGuardrail
        case freeModelTrainingViolationByAccount
        case freeModelTrainingViolationByGuardrail
        case paidModelTrainingViolationByAccount
        case paidModelTrainingViolationByGuardrail
        case freeModelPublicationViolationByAccount
        case freeModelPublicationViolationByGuardrail
        case providerRequiresWorkspaceKey
        case byokOnlyRequiresOwnKey
        case privateEndpointRequiresOwnKey
        case serviceTierDisabledByWorkspace
        case modelNotServedByRequiredPreset
        case approvalRequiredByOpenrouter
        case other(String)
    }
}

extension OpenRouter.ShadowRuleEndpointTarget {
    public enum Quantization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case int4
        case int8
        case fp4
        case mxfp4
        case nvfp4
        case fp6
        case fp8
        case mxfp8
        case fp16
        case bf16
        case fp32
        case unknown
        case other(String)
    }
}

extension OpenRouter.ShadowRuleEndpointTarget {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flex
        case priority
        case ultrafast
        case fast
        case turbo
        case highspeed
        case prime
        case other(String)
    }
}
