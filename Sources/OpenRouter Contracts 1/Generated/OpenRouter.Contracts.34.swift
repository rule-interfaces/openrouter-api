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
public import OpenRouter_Types_3

extension OpenRouterContracts1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppRankings: AppRankings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.AppRankingsResponse
        }
    }
}

extension OpenRouterContracts1.Datasets.AppRankings: HTTP.Interface {}

extension OpenRouterContracts1.Datasets.AppRankings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets/app-rankings"
        HTTP.Query.form(OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.self)
    }
}

extension OpenRouterContracts1.Datasets.AppRankings {
    public enum Request {}
}

extension OpenRouterContracts1.Datasets.AppRankings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var category: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Category?
        public var subcategory: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Subcategory?
        public var sort: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Sort?
        public var startDate: String?
        public var endDate: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            category: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Category? = nil,
            subcategory: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Subcategory? = nil,
            sort: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Sort? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.category = category
            self.subcategory = subcategory
            self.sort = sort
            self.startDate = startDate
            self.endDate = endDate
            self.limit = limit
            self.offset = offset
        }
    }
}

extension OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Category {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Subcategory {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case coding
        case creative
        case productivity
        case entertainment
        case business
        case developerTools = "developer-tools"
    }
}

extension OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery {
    public enum Subcategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cliAgent = "cli-agent"
        case ideExtension = "ide-extension"
        case cloudAgent = "cloud-agent"
        case programmingApp = "programming-app"
        case nativeAppBuilder = "native-app-builder"
        case agentFramework = "agent-framework"
        case security
        case creativeWriting = "creative-writing"
        case videoGen = "video-gen"
        case imageGen = "image-gen"
        case audioGen = "audio-gen"
        case design
        case roleplay
        case game
        case writingAssistant = "writing-assistant"
        case generalChat = "general-chat"
        case personalAgent = "personal-agent"
        case legal
        case research
        case education
        case workflowAutomation = "workflow-automation"
        case meetingAssistant = "meeting-assistant"
        case salesMarketing = "sales-marketing"
        case customerSupport = "customer-support"
    }
}

extension OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case popular
        case trending
    }
}
