public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailModerationPolicyConfig: Hashable, Sendable, JSON.Coded {
        public var armor: OpenRouter.GuardrailModerationPolicyConfig.Armor?
        public var broadcastModelArmorFlaggedRequests: Bool?
        public var contentFilterBlocksRequests: Bool?
        public var contentFilterBuiltins: [OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins]?
        public var contentFilterPatterns: [String]?
        public var contentFilters: [OpenRouter.GuardrailModerationPolicyConfig.ContentFilters]?
        public var enableModelArmorInjectionProtection: Bool?
        public var lakeraInjectionProtectionMode: OpenRouter.GuardrailModerationPolicyConfig.LakeraInjectionProtectionMode?
        public var modelArmorInjectionConfidenceLevel: OpenRouter.GuardrailModerationPolicyConfig.ModelArmorInjectionConfidenceLevel?
        public var modelArmorInjectionProtectionMode: OpenRouter.GuardrailModerationPolicyConfig.ModelArmorInjectionProtectionMode?
        public var piiFilters: [OpenRouter.GuardrailModerationPolicyConfig.PiiFilters]?
        public var platformImageModeratedProviders: [String]?
        public var platformModeratedProviders: [String]?

        public init(
            armor: OpenRouter.GuardrailModerationPolicyConfig.Armor? = nil,
            broadcastModelArmorFlaggedRequests: Bool? = nil,
            contentFilterBlocksRequests: Bool? = nil,
            contentFilterBuiltins: [OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins]? = nil,
            contentFilterPatterns: [String]? = nil,
            contentFilters: [OpenRouter.GuardrailModerationPolicyConfig.ContentFilters]? = nil,
            enableModelArmorInjectionProtection: Bool? = nil,
            lakeraInjectionProtectionMode: OpenRouter.GuardrailModerationPolicyConfig.LakeraInjectionProtectionMode? = nil,
            modelArmorInjectionConfidenceLevel: OpenRouter.GuardrailModerationPolicyConfig.ModelArmorInjectionConfidenceLevel? = nil,
            modelArmorInjectionProtectionMode: OpenRouter.GuardrailModerationPolicyConfig.ModelArmorInjectionProtectionMode? = nil,
            piiFilters: [OpenRouter.GuardrailModerationPolicyConfig.PiiFilters]? = nil,
            platformImageModeratedProviders: [String]? = nil,
            platformModeratedProviders: [String]? = nil
        ) {
            self.armor = armor
            self.broadcastModelArmorFlaggedRequests = broadcastModelArmorFlaggedRequests
            self.contentFilterBlocksRequests = contentFilterBlocksRequests
            self.contentFilterBuiltins = contentFilterBuiltins
            self.contentFilterPatterns = contentFilterPatterns
            self.contentFilters = contentFilters
            self.enableModelArmorInjectionProtection = enableModelArmorInjectionProtection
            self.lakeraInjectionProtectionMode = lakeraInjectionProtectionMode
            self.modelArmorInjectionConfidenceLevel = modelArmorInjectionConfidenceLevel
            self.modelArmorInjectionProtectionMode = modelArmorInjectionProtectionMode
            self.piiFilters = piiFilters
            self.platformImageModeratedProviders = platformImageModeratedProviders
            self.platformModeratedProviders = platformModeratedProviders
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.Armor.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforce": .enforce
            case "audit": .audit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforce: "enforce"
        case .audit: "audit"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.Armor.OnError {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.Armor {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforce
        case audit
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.Armor {
    public enum OnError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redact": .redact
            case "block": .block
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redact: "redact"
        case .block: "block"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.ScanScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user_only": .userOnly
            case "all_messages": .allMessages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userOnly: "user_only"
        case .allMessages: "all_messages"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.Slug {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "phone": .phone
            case "ssn": .ssn
            case "credit-card": .creditCard
            case "ip-address": .ipAddress
            case "secrets": .secrets
            case "person-name": .personName
            case "address": .address
            case "regex-prompt-injection": .regexPromptInjection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .phone: "phone"
        case .ssn: "ssn"
        case .creditCard: "credit-card"
        case .ipAddress: "ip-address"
        case .secrets: "secrets"
        case .personName: "person-name"
        case .address: "address"
        case .regexPromptInjection: "regex-prompt-injection"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redact
        case block
        case flag
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins {
    public enum ScanScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userOnly
        case allMessages
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins {
    public enum Slug: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case phone
        case ssn
        case creditCard
        case ipAddress
        case secrets
        case personName
        case address
        case regexPromptInjection
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ContentFilters.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redact": .redact
            case "block": .block
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redact: "redact"
        case .block: "block"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ContentFilters {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redact
        case block
        case flag
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.LakeraInjectionProtectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ModelArmorInjectionConfidenceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.ModelArmorInjectionProtectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.PiiFilters.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redact": .redact
            case "block": .block
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redact: "redact"
        case .block: "block"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig.PiiFilters {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redact
        case block
        case flag
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Armor: Hashable, Sendable, JSON.Coded {
        public var classifierContext: OpenRouter.ArmorContext?
        public var mode: OpenRouter.GuardrailModerationPolicyConfig.Armor.Mode?
        public var onError: OpenRouter.GuardrailModerationPolicyConfig.Armor.OnError?
        public var useCcStyleDefaultRules: Bool?

        public init(
            classifierContext: OpenRouter.ArmorContext? = nil,
            mode: OpenRouter.GuardrailModerationPolicyConfig.Armor.Mode? = nil,
            onError: OpenRouter.GuardrailModerationPolicyConfig.Armor.OnError? = nil,
            useCcStyleDefaultRules: Bool? = nil
        ) {
            self.classifierContext = classifierContext
            self.mode = mode
            self.onError = onError
            self.useCcStyleDefaultRules = useCcStyleDefaultRules
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterBuiltins: Hashable, Sendable, JSON.Coded {
        public var action: OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.Action
        public var slug: OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.Slug
        public var label: String?
        public var scanScope: OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.ScanScope?

        public init(
            action: OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.Action,
            slug: OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.Slug,
            label: String? = nil,
            scanScope: OpenRouter.GuardrailModerationPolicyConfig.ContentFilterBuiltins.ScanScope? = nil
        ) {
            self.action = action
            self.slug = slug
            self.label = label
            self.scanScope = scanScope
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilters: Hashable, Sendable, JSON.Coded {
        public var action: OpenRouter.GuardrailModerationPolicyConfig.ContentFilters.Action
        public var pattern: String
        public var label: String?
        public var name: String?

        public init(action: OpenRouter.GuardrailModerationPolicyConfig.ContentFilters.Action, pattern: String, label: String? = nil, name: String? = nil) {
            self.action = action
            self.pattern = pattern
            self.label = label
            self.name = name
        }
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig {
    public enum LakeraInjectionProtectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case flag
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig {
    public enum ModelArmorInjectionConfidenceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig {
    public enum ModelArmorInjectionProtectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case flag
        case other(String)
    }
}

extension OpenRouter.GuardrailModerationPolicyConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PiiFilters: Hashable, Sendable, JSON.Coded {
        public var action: OpenRouter.GuardrailModerationPolicyConfig.PiiFilters.Action
        public var entityType: String
        public var scoreThreshold: Double?

        public init(action: OpenRouter.GuardrailModerationPolicyConfig.PiiFilters.Action, entityType: String, scoreThreshold: Double? = nil) {
            self.action = action
            self.entityType = entityType
            self.scoreThreshold = scoreThreshold
        }
    }
}
