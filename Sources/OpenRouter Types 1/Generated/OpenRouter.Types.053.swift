public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailModelAvailabilityPolicyAuthoringConfig: Hashable, Sendable, JSON.Coded {
        public var allowProvisionalProviders: Bool?
        public var allowSafetyRetentionGoogle: Bool?
        public var allowSafetyRetentionOpenai: Bool?
        public var allowSafetyRetentionOther: Bool?
        public var allowedDataRegions: [String]?
        public var allowedModels: [String]?
        public var allowedProviders: [String]?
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
        public var platformBannedAuthors: [String]?
        public var platformBannedModels: [String]?
        public var platformBannedProviders: [String]?
        public var requireEuDataRegion: Bool?

        public init(
            allowProvisionalProviders: Bool? = nil,
            allowSafetyRetentionGoogle: Bool? = nil,
            allowSafetyRetentionOpenai: Bool? = nil,
            allowSafetyRetentionOther: Bool? = nil,
            allowedDataRegions: [String]? = nil,
            allowedModels: [String]? = nil,
            allowedProviders: [String]? = nil,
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
            platformBannedAuthors: [String]? = nil,
            platformBannedModels: [String]? = nil,
            platformBannedProviders: [String]? = nil,
            requireEuDataRegion: Bool? = nil
        ) {
            self.allowProvisionalProviders = allowProvisionalProviders
            self.allowSafetyRetentionGoogle = allowSafetyRetentionGoogle
            self.allowSafetyRetentionOpenai = allowSafetyRetentionOpenai
            self.allowSafetyRetentionOther = allowSafetyRetentionOther
            self.allowedDataRegions = allowedDataRegions
            self.allowedModels = allowedModels
            self.allowedProviders = allowedProviders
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
            self.platformBannedAuthors = platformBannedAuthors
            self.platformBannedModels = platformBannedModels
            self.platformBannedProviders = platformBannedProviders
            self.requireEuDataRegion = requireEuDataRegion
        }
    }
}
