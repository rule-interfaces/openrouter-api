public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rerank: Rerank.Interface, Sendable {
        public protocol Interface {
            var models: OpenRouterContracts3.Rerank.Models { get }
            func create(_ request: OpenRouterContracts3.Rerank.Request.Create) async throws(OpenRouter.Failure) -> OpenRouterContracts3.Rerank.Reply.Create
        }
    }
}

extension OpenRouterContracts3.Rerank: HTTP.Interface {}

extension OpenRouterContracts3.Rerank.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/rerank"
        HTTP.Body.json(OpenRouterContracts3.Rerank.Request.Create.self)
    }
}

extension OpenRouterContracts3.Rerank {
    public enum Request {}
}

extension OpenRouterContracts3.Rerank.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var documents: [OpenRouterContracts3.Rerank.Request.Create.Documents]
        public var model: String
        public var query: String
        public var provider: OpenRouter.ProviderPreferences?
        public var sessionId: String?
        public var topN: Int64?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            documents: [OpenRouterContracts3.Rerank.Request.Create.Documents],
            model: String,
            query: String,
            provider: OpenRouter.ProviderPreferences? = nil,
            sessionId: String? = nil,
            topN: Int64? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.documents = documents
            self.model = model
            self.query = query
            self.provider = provider
            self.sessionId = sessionId
            self.topN = topN
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts3.Rerank {
    public enum Reply {}
}

extension OpenRouterContracts3.Rerank.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var results: [OpenRouterContracts3.Rerank.Reply.Create.Results]
        public var id: String?
        public var provider: String?
        public var usage: OpenRouterContracts3.Rerank.Reply.Create.Usage?

        public init(
            model: String,
            results: [OpenRouterContracts3.Rerank.Reply.Create.Results],
            id: String? = nil,
            provider: String? = nil,
            usage: OpenRouterContracts3.Rerank.Reply.Create.Usage? = nil
        ) {
            self.model = model
            self.results = results
            self.id = id
            self.provider = provider
            self.usage = usage
        }
    }
}

extension OpenRouterContracts3.Rerank.Request.Create.Documents {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try OpenRouterContracts3.Rerank.Request.Create.Documents.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try OpenRouterContracts3.Rerank.Request.Create.Documents.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Rerank.Request.Create.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var image: String?
        public var text: String?

        public init(image: String? = nil, text: String? = nil) {
            self.image = image
            self.text = text
        }
    }
}

extension OpenRouterContracts3.Rerank.Request.Create {
    public enum Documents: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(OpenRouterContracts3.Rerank.Request.Create.Documents.Object)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Rerank.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Document: Hashable, Sendable, JSON.Coded {
        public var image: String?
        public var text: String?

        public init(image: String? = nil, text: String? = nil) {
            self.image = image
            self.text = text
        }
    }
}

extension OpenRouterContracts3.Rerank.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var document: OpenRouterContracts3.Rerank.Reply.Create.Results.Document
        public var index: Int64
        public var relevanceScore: Double

        public init(document: OpenRouterContracts3.Rerank.Reply.Create.Results.Document, index: Int64, relevanceScore: Double) {
            self.document = document
            self.index = index
            self.relevanceScore = relevanceScore
        }
    }
}

extension OpenRouterContracts3.Rerank.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var cost: Double?
        public var searchUnits: Int64?
        public var totalTokens: Int64?

        public init(cost: Double? = nil, searchUnits: Int64? = nil, totalTokens: Int64? = nil) {
            self.cost = cost
            self.searchUnits = searchUnits
            self.totalTokens = totalTokens
        }
    }
}
