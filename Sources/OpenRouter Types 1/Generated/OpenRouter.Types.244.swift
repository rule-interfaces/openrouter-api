public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AABenchmarkEntry: Hashable, Sendable, JSON.Coded {
        public var agenticIndex: Double?
        public var codingAgentIndex: Double?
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
        public var strategyAndOpsIndex: Double?

        public init(
            agenticIndex: Double? = nil,
            codingAgentIndex: Double? = nil,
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
            strategyAndOpsIndex: Double? = nil
        ) {
            self.agenticIndex = agenticIndex
            self.codingAgentIndex = codingAgentIndex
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
            self.strategyAndOpsIndex = strategyAndOpsIndex
        }
    }
}
