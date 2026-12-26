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
    public struct RankingsDaily: RankingsDaily.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.RankingsDailyResponse
        }
    }
}

extension OpenRouterContracts1.Datasets.RankingsDaily: HTTP.Interface {}

extension OpenRouterContracts1.Datasets.RankingsDaily.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets/rankings-daily"
        HTTP.Query.form(OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.self)
    }
}

extension OpenRouterContracts1.Datasets.RankingsDaily {
    public enum Request {}
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String?
        public var endDate: String?
        public var period: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Period?
        public var modality: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Modality?
        public var contextBucket: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.ContextBucket?
        public var category: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Category?
        public var languageType: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.LanguageType?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            period: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Period? = nil,
            modality: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Modality? = nil,
            contextBucket: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.ContextBucket? = nil,
            category: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Category? = nil,
            languageType: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.LanguageType? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.period = period
            self.modality = modality
            self.contextBucket = contextBucket
            self.category = category
            self.languageType = languageType
        }
    }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Period {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Modality {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.ContextBucket {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Category {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.LanguageType {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery {
    public enum Modality: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case text
        case image
        case imageOutput = "image_output"
        case audio
        case toolCalling = "tool_calling"
    }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery {
    public enum ContextBucket: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1K = "1K"
        case _10K = "10K"
        case _100K = "100K"
        case _1M = "1M"
        case _10M = "10M"
    }
}

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery {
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

extension OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery {
    public enum LanguageType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case natural
        case programming
    }
}
