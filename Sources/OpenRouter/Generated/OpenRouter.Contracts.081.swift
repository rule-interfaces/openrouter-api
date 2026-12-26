public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.Guardrails {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Guardrails.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Guardrails.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.GetGuardrailResponse { try await self.contract.guardrails.get(id: self.id) }

    public func update(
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
    ) async throws(OpenRouter.Failure) -> OpenRouter.UpdateGuardrailResponse {
        try await self.contract.guardrails.update(
            id: self.id,
            OpenRouterContracts2.Guardrails.Request.Update(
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
                name: name,
                resetInterval: resetInterval
            )
        )
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.DeleteGuardrailResponse { try await self.contract.guardrails.delete(id: self.id) }
}
