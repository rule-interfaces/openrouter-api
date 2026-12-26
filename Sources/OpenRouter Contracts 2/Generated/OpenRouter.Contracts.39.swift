public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            var endpoints: OpenRouterContracts2.Models.Endpoints { get }
            var count: OpenRouterContracts2.Models.Count { get }
            var user: OpenRouterContracts2.Models.User { get }
            func list(_ query: OpenRouterContracts2.Models.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ModelsListResponse
        }
    }
}

extension OpenRouterContracts2.Models: HTTP.Interface {}

extension OpenRouterContracts2.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/models"
        HTTP.Query.form(OpenRouterContracts2.Models.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Models {
    public enum Request {}
}

extension OpenRouterContracts2.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var category: OpenRouterContracts2.Models.Request.ListQuery.Category?
        public var supportedParameters: String?
        public var outputModalities: String?
        public var sort: OpenRouterContracts2.Models.Request.ListQuery.Sort?
        public var q: String?
        public var inputModalities: String?
        public var endpoints: String?
        public var context: Int64?
        public var minPrice: Double?
        public var maxPrice: Double?
        public var arch: String?
        public var modelAuthors: String?
        public var providers: String?
        public var distillable: OpenRouterContracts2.Models.Request.ListQuery.Distillable?
        public var zdr: OpenRouterContracts2.Models.Request.ListQuery.Zdr?
        public var region: OpenRouterContracts2.Models.Request.ListQuery.Region?
        public var minOutputPrice: Double?
        public var maxOutputPrice: Double?
        public var minAgeDays: Int64?
        public var maxAgeDays: Int64?
        public var minIntelligenceIndex: Double?
        public var maxIntelligenceIndex: Double?
        public var minCodingIndex: Double?
        public var maxCodingIndex: Double?
        public var minAgenticIndex: Double?
        public var maxAgenticIndex: Double?
        public var minFinanceAndAccountingIndex: Double?
        public var maxFinanceAndAccountingIndex: Double?
        public var minStrategyAndOpsIndex: Double?
        public var maxStrategyAndOpsIndex: Double?
        public var minLegalIndex: Double?
        public var maxLegalIndex: Double?
        public var minHealthcareAndMedicalIndex: Double?
        public var maxHealthcareAndMedicalIndex: Double?
        public var minEngineeringIndex: Double?
        public var maxEngineeringIndex: Double?
        public var minEconomicsIndex: Double?
        public var maxEconomicsIndex: Double?
        public var minCyberIndex: Double?
        public var maxCyberIndex: Double?
        public var minOpennessIndex: Double?
        public var maxOpennessIndex: Double?
        public var minMultilingualIndex: Double?
        public var maxMultilingualIndex: Double?
        public var minDecisionIndex: Double?
        public var maxDecisionIndex: Double?
        public var minCodingAgentIndex: Double?
        public var maxCodingAgentIndex: Double?
        public var minToolSuccessRate: Double?
        public var maxToolSuccessRate: Double?

        public init(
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
        ) {
            self.offset = offset
            self.limit = limit
            self.category = category
            self.supportedParameters = supportedParameters
            self.outputModalities = outputModalities
            self.sort = sort
            self.q = q
            self.inputModalities = inputModalities
            self.endpoints = endpoints
            self.context = context
            self.minPrice = minPrice
            self.maxPrice = maxPrice
            self.arch = arch
            self.modelAuthors = modelAuthors
            self.providers = providers
            self.distillable = distillable
            self.zdr = zdr
            self.region = region
            self.minOutputPrice = minOutputPrice
            self.maxOutputPrice = maxOutputPrice
            self.minAgeDays = minAgeDays
            self.maxAgeDays = maxAgeDays
            self.minIntelligenceIndex = minIntelligenceIndex
            self.maxIntelligenceIndex = maxIntelligenceIndex
            self.minCodingIndex = minCodingIndex
            self.maxCodingIndex = maxCodingIndex
            self.minAgenticIndex = minAgenticIndex
            self.maxAgenticIndex = maxAgenticIndex
            self.minFinanceAndAccountingIndex = minFinanceAndAccountingIndex
            self.maxFinanceAndAccountingIndex = maxFinanceAndAccountingIndex
            self.minStrategyAndOpsIndex = minStrategyAndOpsIndex
            self.maxStrategyAndOpsIndex = maxStrategyAndOpsIndex
            self.minLegalIndex = minLegalIndex
            self.maxLegalIndex = maxLegalIndex
            self.minHealthcareAndMedicalIndex = minHealthcareAndMedicalIndex
            self.maxHealthcareAndMedicalIndex = maxHealthcareAndMedicalIndex
            self.minEngineeringIndex = minEngineeringIndex
            self.maxEngineeringIndex = maxEngineeringIndex
            self.minEconomicsIndex = minEconomicsIndex
            self.maxEconomicsIndex = maxEconomicsIndex
            self.minCyberIndex = minCyberIndex
            self.maxCyberIndex = maxCyberIndex
            self.minOpennessIndex = minOpennessIndex
            self.maxOpennessIndex = maxOpennessIndex
            self.minMultilingualIndex = minMultilingualIndex
            self.maxMultilingualIndex = maxMultilingualIndex
            self.minDecisionIndex = minDecisionIndex
            self.maxDecisionIndex = maxDecisionIndex
            self.minCodingAgentIndex = minCodingAgentIndex
            self.maxCodingAgentIndex = maxCodingAgentIndex
            self.minToolSuccessRate = minToolSuccessRate
            self.maxToolSuccessRate = maxToolSuccessRate
        }
    }
}

extension OpenRouterContracts2.Models.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Models.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Models.Request.ListQuery.Distillable {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Models.Request.ListQuery.Zdr {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Models.Request.ListQuery.Region {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Models.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case programming
        case roleplay
        case marketing
        case marketingSeo = "marketing/seo"
        case technology
        case science
        case translation
        case legal
        case finance
        case health
        case trivia
        case academia
    }
}

extension OpenRouterContracts2.Models.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mostPopular = "most-popular"
        case newest
        case topWeekly = "top-weekly"
        case pricingLowToHigh = "pricing-low-to-high"
        case pricingHighToLow = "pricing-high-to-low"
        case contextHighToLow = "context-high-to-low"
        case throughputHighToLow = "throughput-high-to-low"
        case latencyLowToHigh = "latency-low-to-high"
        case intelligenceHighToLow = "intelligence-high-to-low"
        case codingHighToLow = "coding-high-to-low"
        case agenticHighToLow = "agentic-high-to-low"
        case financeAndAccountingHighToLow = "finance-and-accounting-high-to-low"
        case strategyAndOpsHighToLow = "strategy-and-ops-high-to-low"
        case legalHighToLow = "legal-high-to-low"
        case healthcareAndMedicalHighToLow = "healthcare-and-medical-high-to-low"
        case engineeringHighToLow = "engineering-high-to-low"
        case economicsHighToLow = "economics-high-to-low"
        case cyberHighToLow = "cyber-high-to-low"
        case opennessHighToLow = "openness-high-to-low"
        case multilingualHighToLow = "multilingual-high-to-low"
        case decisionHighToLow = "decision-high-to-low"
        case codingAgentHighToLow = "coding-agent-high-to-low"
        case designArenaEloHighToLow = "design-arena-elo-high-to-low"
    }
}

extension OpenRouterContracts2.Models.Request.ListQuery {
    public enum Distillable: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension OpenRouterContracts2.Models.Request.ListQuery {
    public enum Zdr: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case strict
    }
}

extension OpenRouterContracts2.Models.Request.ListQuery {
    public enum Region: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eu
        case us
    }
}
