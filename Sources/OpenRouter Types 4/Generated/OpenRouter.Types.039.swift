public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnifiedBenchmarksAAItem: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var modelPermaslug: String
        public let source: OpenRouter.UnifiedBenchmarksAAItem.Source
        public var agenticIndex: Double?
        public var codingAgentIndex: Double?
        public var codingAgentName: String?
        public var codingIndex: Double?
        public var cyberIndex: Double?
        public var decisionIndex: Double?
        public var economicsIndex: Double?
        public var engineeringIndex: Double?
        public var financeAndAccountingIndex: Double?
        public var healthcareAndMedicalIndex: Double?
        public var intelligenceIndex: Double?
        public var legalIndex: Double?
        public var multilingualIndex: Double?
        public var opennessIndex: Double?
        public var pricing: OpenRouter.UnifiedBenchmarkPricing?
        public var strategyAndOpsIndex: Double?

        public init(
            displayName: String,
            modelPermaslug: String,
            agenticIndex: Double? = nil,
            codingAgentIndex: Double? = nil,
            codingAgentName: String? = nil,
            codingIndex: Double? = nil,
            cyberIndex: Double? = nil,
            decisionIndex: Double? = nil,
            economicsIndex: Double? = nil,
            engineeringIndex: Double? = nil,
            financeAndAccountingIndex: Double? = nil,
            healthcareAndMedicalIndex: Double? = nil,
            intelligenceIndex: Double? = nil,
            legalIndex: Double? = nil,
            multilingualIndex: Double? = nil,
            opennessIndex: Double? = nil,
            pricing: OpenRouter.UnifiedBenchmarkPricing? = nil,
            strategyAndOpsIndex: Double? = nil
        ) {
            self.displayName = displayName
            self.modelPermaslug = modelPermaslug
            self.agenticIndex = agenticIndex
            self.codingAgentIndex = codingAgentIndex
            self.codingAgentName = codingAgentName
            self.codingIndex = codingIndex
            self.cyberIndex = cyberIndex
            self.decisionIndex = decisionIndex
            self.economicsIndex = economicsIndex
            self.engineeringIndex = engineeringIndex
            self.financeAndAccountingIndex = financeAndAccountingIndex
            self.healthcareAndMedicalIndex = healthcareAndMedicalIndex
            self.intelligenceIndex = intelligenceIndex
            self.legalIndex = legalIndex
            self.multilingualIndex = multilingualIndex
            self.opennessIndex = opennessIndex
            self.pricing = pricing
            self.strategyAndOpsIndex = strategyAndOpsIndex
            self.source = .artificialAnalysis
        }

        private init(
            displayName: String,
            modelPermaslug: String,
            source: OpenRouter.UnifiedBenchmarksAAItem.Source,
            agenticIndex: Double?,
            codingAgentIndex: Double?,
            codingAgentName: String?,
            codingIndex: Double?,
            cyberIndex: Double?,
            decisionIndex: Double?,
            economicsIndex: Double?,
            engineeringIndex: Double?,
            financeAndAccountingIndex: Double?,
            healthcareAndMedicalIndex: Double?,
            intelligenceIndex: Double?,
            legalIndex: Double?,
            multilingualIndex: Double?,
            opennessIndex: Double?,
            pricing: OpenRouter.UnifiedBenchmarkPricing?,
            strategyAndOpsIndex: Double?
        ) {
            self.displayName = displayName
            self.modelPermaslug = modelPermaslug
            self.source = source
            self.agenticIndex = agenticIndex
            self.codingAgentIndex = codingAgentIndex
            self.codingAgentName = codingAgentName
            self.codingIndex = codingIndex
            self.cyberIndex = cyberIndex
            self.decisionIndex = decisionIndex
            self.economicsIndex = economicsIndex
            self.engineeringIndex = engineeringIndex
            self.financeAndAccountingIndex = financeAndAccountingIndex
            self.healthcareAndMedicalIndex = healthcareAndMedicalIndex
            self.intelligenceIndex = intelligenceIndex
            self.legalIndex = legalIndex
            self.multilingualIndex = multilingualIndex
            self.opennessIndex = opennessIndex
            self.pricing = pricing
            self.strategyAndOpsIndex = strategyAndOpsIndex
        }
    }
}

extension OpenRouter.UnifiedBenchmarksAAItem.Source {
    public var description: String { rawValue }
}

extension OpenRouter.UnifiedBenchmarksAAItem {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case artificialAnalysis = "artificial-analysis"
    }
}
