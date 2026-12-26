public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            var results: OpenRouterContracts1.Batches.Results { get }
            func list(_ query: OpenRouterContracts1.Batches.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.BatchListResponse
            func create(_ request: OpenRouterContracts1.Batches.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.BatchObject
            func get(id: String) async throws(OpenRouter.Failure) -> OpenRouter.BatchObject
            func delete(id: String) async throws(OpenRouter.Failure) -> OpenRouter.BatchDeletedObject
            func cancel(id: String) async throws(OpenRouter.Failure) -> OpenRouter.BatchObject
        }
    }
}

extension OpenRouterContracts1.Batches: HTTP.Interface {}

extension OpenRouterContracts1.Batches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/batches"
        HTTP.Query.form(OpenRouterContracts1.Batches.Request.ListQuery.self)
    }
}

extension OpenRouterContracts1.Batches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/batches"
        HTTP.Body.json(OpenRouterContracts1.Batches.Request.Create.self)
    }
}

extension OpenRouterContracts1.Batches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/batches"
        \.id
    }
}

extension OpenRouterContracts1.Batches.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/batches"
        \.id
    }
}

extension OpenRouterContracts1.Batches.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/batches"
        \.id
        "cancel"
    }
}

extension OpenRouterContracts1.Batches {
    public enum Request {}
}

extension OpenRouterContracts1.Batches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var status: [OpenRouterContracts1.Batches.Request.ListQuery.Status]?
        public var createdAfter: OpenRouter.BatchListTimestampForm?
        public var createdBefore: OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore?

        public init(
            limit: Int64? = nil,
            after: String? = nil,
            status: [OpenRouterContracts1.Batches.Request.ListQuery.Status]? = nil,
            createdAfter: OpenRouter.BatchListTimestampForm? = nil,
            createdBefore: OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore? = nil
        ) {
            self.limit = limit
            self.after = after
            self.status = status
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
        }
    }
}

extension OpenRouterContracts1.Batches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Absent(OpenRouterContracts1.Batches.Request.Create.CompletionWindow._24H)
        public let completionWindow: OpenRouterContracts1.Batches.Request.Create.CompletionWindow
        public var endpoint: OpenRouterContracts1.Batches.Request.Create.Endpoint
        public var model: String
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var input: OpenRouter.BatchInputReference?
        public var provider: OpenRouter.BatchProviderPreferences?
        public var requests: [OpenRouterContracts1.Batches.Request.Create.Requests]?

        public init(
            endpoint: OpenRouterContracts1.Batches.Request.Create.Endpoint,
            model: String,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            input: OpenRouter.BatchInputReference? = nil,
            provider: OpenRouter.BatchProviderPreferences? = nil,
            requests: [OpenRouterContracts1.Batches.Request.Create.Requests]? = nil
        ) {
            self.endpoint = endpoint
            self.model = model
            self.callbackUrl = callbackUrl
            self.input = input
            self.provider = provider
            self.requests = requests
            self.completionWindow = ._24H
        }

        private init(
            completionWindow: OpenRouterContracts1.Batches.Request.Create.CompletionWindow,
            endpoint: OpenRouterContracts1.Batches.Request.Create.Endpoint,
            model: String,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            input: OpenRouter.BatchInputReference?,
            provider: OpenRouter.BatchProviderPreferences?,
            requests: [OpenRouterContracts1.Batches.Request.Create.Requests]?
        ) {
            self.completionWindow = completionWindow
            self.endpoint = endpoint
            self.model = model
            self.callbackUrl = callbackUrl
            self.input = input
            self.provider = provider
            self.requests = requests
        }
    }
}

extension OpenRouterContracts1.Batches.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore.`Any` {
    public static var fields: OpenRouter.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenRouter.read(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields, node) { return .date(value) }
                if let value = OpenRouter.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields.serialize(value, into: &node)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore {
    public static var fields: OpenRouter.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenRouter.read(OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore.`Any`.fields, node) { return .any(value) }
                if let value = OpenRouter.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .any(let value): try OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore.`Any`.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore {
    public indirect enum `Any`: Hashable, Sendable, Form.Coded {
        case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(String)
    }
}

extension OpenRouterContracts1.Batches.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case validating
        case inProgress = "in_progress"
        case completed
        case failed
        case expired
        case cancelled
    }
}

extension OpenRouterContracts1.Batches.Request.ListQuery {
    public indirect enum CreatedBefore: Hashable, Sendable, Form.Coded {
        case text(String)
        case any(OpenRouterContracts1.Batches.Request.ListQuery.CreatedBefore.`Any`)
    }
}

extension OpenRouterContracts1.Batches.Request.Create.CompletionWindow {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Batches.Request.Create.Endpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "/v1/chat/completions": .v1ChatCompletions
            case "/v1/responses": .v1Responses
            case "/v1/messages": .v1Messages
            case "/v1/embeddings": .v1Embeddings
            case "/v1/audio/speech": .v1AudioSpeech
            case "/v1/audio/transcriptions": .v1AudioTranscriptions
            case "/v1/images/generations": .v1ImagesGenerations
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v1ChatCompletions: "/v1/chat/completions"
        case .v1Responses: "/v1/responses"
        case .v1Messages: "/v1/messages"
        case .v1Embeddings: "/v1/embeddings"
        case .v1AudioSpeech: "/v1/audio/speech"
        case .v1AudioTranscriptions: "/v1/audio/transcriptions"
        case .v1ImagesGenerations: "/v1/images/generations"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Batches.Request.Create {
    public enum CompletionWindow: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension OpenRouterContracts1.Batches.Request.Create {
    public enum Endpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1ChatCompletions
        case v1Responses
        case v1Messages
        case v1Embeddings
        case v1AudioSpeech
        case v1AudioTranscriptions
        case v1ImagesGenerations
        case other(String)
    }
}

extension OpenRouterContracts1.Batches.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var body: JSON
        public var customId: String

        public init(body: JSON, customId: String) {
            self.body = body
            self.customId = customId
        }
    }
}
