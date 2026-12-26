public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Models: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var models: OpenRouter.Path.Models { .init(contract: contract) }
}

extension OpenRouter.Path.Models {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        category: OpenRouterContracts2.Models.Request.ListQuery.Category? = nil,
        supportedParameters: String? = nil,
        outputModalities: String? = nil,
        sort: OpenRouterContracts2.Models.Request.ListQuery.Sort? = nil,
        q: String? = nil,
        inputModalities: String? = nil,
        endpoints: String? = nil,
        context: Int64? = nil,
        minPrice: Double? = nil,
        maxPrice: Double? = nil,
        arch: String? = nil,
        modelAuthors: String? = nil,
        providers: String? = nil,
        distillable: OpenRouterContracts2.Models.Request.ListQuery.Distillable? = nil,
        zdr: OpenRouterContracts2.Models.Request.ListQuery.Zdr? = nil,
        region: OpenRouterContracts2.Models.Request.ListQuery.Region? = nil,
        minOutputPrice: Double? = nil,
        maxOutputPrice: Double? = nil,
        minAgeDays: Int64? = nil,
        maxAgeDays: Int64? = nil,
        minIntelligenceIndex: Double? = nil,
        maxIntelligenceIndex: Double? = nil,
        minCodingIndex: Double? = nil,
        maxCodingIndex: Double? = nil,
        minAgenticIndex: Double? = nil,
        maxAgenticIndex: Double? = nil,
        minFinanceAndAccountingIndex: Double? = nil,
        maxFinanceAndAccountingIndex: Double? = nil,
        minStrategyAndOpsIndex: Double? = nil,
        maxStrategyAndOpsIndex: Double? = nil,
        minLegalIndex: Double? = nil,
        maxLegalIndex: Double? = nil,
        minHealthcareAndMedicalIndex: Double? = nil,
        maxHealthcareAndMedicalIndex: Double? = nil,
        minEngineeringIndex: Double? = nil,
        maxEngineeringIndex: Double? = nil,
        minEconomicsIndex: Double? = nil,
        maxEconomicsIndex: Double? = nil,
        minCyberIndex: Double? = nil,
        maxCyberIndex: Double? = nil,
        minOpennessIndex: Double? = nil,
        maxOpennessIndex: Double? = nil,
        minMultilingualIndex: Double? = nil,
        maxMultilingualIndex: Double? = nil,
        minDecisionIndex: Double? = nil,
        maxDecisionIndex: Double? = nil,
        minCodingAgentIndex: Double? = nil,
        maxCodingAgentIndex: Double? = nil,
        minToolSuccessRate: Double? = nil,
        maxToolSuccessRate: Double? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ModelsListResponse {
        try await self.contract.models.list(
            OpenRouterContracts2.Models.Request.ListQuery(
                offset: offset,
                limit: limit,
                category: category,
                supportedParameters: supportedParameters,
                outputModalities: outputModalities,
                sort: sort,
                q: q,
                inputModalities: inputModalities,
                endpoints: endpoints,
                context: context,
                minPrice: minPrice,
                maxPrice: maxPrice,
                arch: arch,
                modelAuthors: modelAuthors,
                providers: providers,
                distillable: distillable,
                zdr: zdr,
                region: region,
                minOutputPrice: minOutputPrice,
                maxOutputPrice: maxOutputPrice,
                minAgeDays: minAgeDays,
                maxAgeDays: maxAgeDays,
                minIntelligenceIndex: minIntelligenceIndex,
                maxIntelligenceIndex: maxIntelligenceIndex,
                minCodingIndex: minCodingIndex,
                maxCodingIndex: maxCodingIndex,
                minAgenticIndex: minAgenticIndex,
                maxAgenticIndex: maxAgenticIndex,
                minFinanceAndAccountingIndex: minFinanceAndAccountingIndex,
                maxFinanceAndAccountingIndex: maxFinanceAndAccountingIndex,
                minStrategyAndOpsIndex: minStrategyAndOpsIndex,
                maxStrategyAndOpsIndex: maxStrategyAndOpsIndex,
                minLegalIndex: minLegalIndex,
                maxLegalIndex: maxLegalIndex,
                minHealthcareAndMedicalIndex: minHealthcareAndMedicalIndex,
                maxHealthcareAndMedicalIndex: maxHealthcareAndMedicalIndex,
                minEngineeringIndex: minEngineeringIndex,
                maxEngineeringIndex: maxEngineeringIndex,
                minEconomicsIndex: minEconomicsIndex,
                maxEconomicsIndex: maxEconomicsIndex,
                minCyberIndex: minCyberIndex,
                maxCyberIndex: maxCyberIndex,
                minOpennessIndex: minOpennessIndex,
                maxOpennessIndex: maxOpennessIndex,
                minMultilingualIndex: minMultilingualIndex,
                maxMultilingualIndex: maxMultilingualIndex,
                minDecisionIndex: minDecisionIndex,
                maxDecisionIndex: maxDecisionIndex,
                minCodingAgentIndex: minCodingAgentIndex,
                maxCodingAgentIndex: maxCodingAgentIndex,
                minToolSuccessRate: minToolSuccessRate,
                maxToolSuccessRate: maxToolSuccessRate
            )
        )
    }
}
