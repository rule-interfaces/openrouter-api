public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path {
    public struct Guardrails: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var guardrails: OpenRouter.Path.Guardrails { .init(contract: contract) }
}

extension OpenRouter.Path.Guardrails {
    public func list(offset: Int64? = nil, limit: Int64? = nil, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListGuardrailsResponse {
        try await self.contract.guardrails.list(OpenRouterContracts2.Guardrails.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId))
    }

    public func create(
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
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreateGuardrailResponse {
        try await self.contract.guardrails.create(
            OpenRouterContracts2.Guardrails.Request.Create(
                name: name,
                allowProvisionalProviders: allowProvisionalProviders,
                allowSafetyRetentionGoogle: allowSafetyRetentionGoogle,
                allowSafetyRetentionOpenai: allowSafetyRetentionOpenai,
                allowSafetyRetentionOther: allowSafetyRetentionOther,
                allowedDataRegions: allowedDataRegions,
                allowedModels: allowedModels,
                allowedProviders: allowedProviders,
                contentFilterBuiltins: contentFilterBuiltins,
                contentFilters: contentFilters,
                description: description,
                enableFreeModelPublication: enableFreeModelPublication,
                enableFreeModelTraining: enableFreeModelTraining,
                enablePaidModelTraining: enablePaidModelTraining,
                enforceFirstPartyHarnessModels: enforceFirstPartyHarnessModels,
                enforceVerifiedZdr: enforceVerifiedZdr,
                enforceZdr: enforceZdr,
                enforceZdrAnthropic: enforceZdrAnthropic,
                enforceZdrGoogle: enforceZdrGoogle,
                enforceZdrOpenai: enforceZdrOpenai,
                enforceZdrOther: enforceZdrOther,
                enforceZdrXai: enforceZdrXai,
                ignoredModels: ignoredModels,
                ignoredProviders: ignoredProviders,
                includeByokInBudgets: includeByokInBudgets,
                limitUsd: limitUsd,
                resetInterval: resetInterval,
                workspaceId: workspaceId
            )
        )
    }
}
