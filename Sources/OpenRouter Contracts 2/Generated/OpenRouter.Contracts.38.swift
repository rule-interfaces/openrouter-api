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

extension OpenRouterContracts2.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts2.Models.User.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ModelsListResponse
        }
    }
}

extension OpenRouterContracts2.Models.User: HTTP.Interface {}

extension OpenRouterContracts2.Models.User.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/models/user"
        HTTP.Query.form(OpenRouterContracts2.Models.User.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Models.User {
    public enum Request {}
}

extension OpenRouterContracts2.Models.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var outputModalities: String?
        public var sort: OpenRouterContracts2.Models.User.Request.ListQuery.Sort?
        public var client: OpenRouterContracts2.Models.User.Request.ListQuery.Client?

        public init(
            offset: Int64? = nil,
            limit: Int64? = nil,
            outputModalities: String? = nil,
            sort: OpenRouterContracts2.Models.User.Request.ListQuery.Sort? = nil,
            client: OpenRouterContracts2.Models.User.Request.ListQuery.Client? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.outputModalities = outputModalities
            self.sort = sort
            self.client = client
        }
    }
}

extension OpenRouterContracts2.Models.User.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Models.User.Request.ListQuery.Client {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Models.User.Request.ListQuery {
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

extension OpenRouterContracts2.Models.User.Request.ListQuery {
    public enum Client: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case claudeCode = "claude_code"
        case claudeDesktop = "claude_desktop"
        case codex
    }
}
