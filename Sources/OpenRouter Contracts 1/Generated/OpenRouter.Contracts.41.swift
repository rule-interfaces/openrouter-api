public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Embeddings: Embeddings.Interface, Sendable {
        public protocol Interface {
            var models: OpenRouterContracts1.Embeddings.Models { get }
            func create(_ request: OpenRouterContracts1.Embeddings.Request.Create) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Embeddings.Reply.Create
        }
    }
}

extension OpenRouterContracts1.Embeddings: HTTP.Interface {}

extension OpenRouterContracts1.Embeddings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/embeddings"
        HTTP.Body.json(OpenRouterContracts1.Embeddings.Request.Create.self)
    }
}

extension OpenRouterContracts1.Embeddings {
    public enum Request {}
}

extension OpenRouterContracts1.Embeddings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: OpenRouterContracts1.Embeddings.Request.Create.Input
        public var model: String
        public var dimensions: Int64?
        public var encodingFormat: OpenRouterContracts1.Embeddings.Request.Create.EncodingFormat?
        public var inputType: String?
        public var provider: OpenRouter.ProviderPreferences?
        public var sessionId: String?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            input: OpenRouterContracts1.Embeddings.Request.Create.Input,
            model: String,
            dimensions: Int64? = nil,
            encodingFormat: OpenRouterContracts1.Embeddings.Request.Create.EncodingFormat? = nil,
            inputType: String? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            sessionId: String? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.input = input
            self.model = model
            self.dimensions = dimensions
            self.encodingFormat = encodingFormat
            self.inputType = inputType
            self.provider = provider
            self.sessionId = sessionId
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts1.Embeddings {
    public enum Reply {}
}

extension OpenRouterContracts1.Embeddings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouterContracts1.Embeddings.Reply.Create.Data]
        public var model: String
        public let object: OpenRouterContracts1.Embeddings.Reply.Create.Object
        public var id: String?
        public var usage: OpenRouterContracts1.Embeddings.Reply.Create.Usage?

        public init(data: [OpenRouterContracts1.Embeddings.Reply.Create.Data], model: String, id: String? = nil, usage: OpenRouterContracts1.Embeddings.Reply.Create.Usage? = nil) {
            self.data = data
            self.model = model
            self.id = id
            self.usage = usage
            self.object = .list
        }

        private init(
            data: [OpenRouterContracts1.Embeddings.Reply.Create.Data],
            model: String,
            object: OpenRouterContracts1.Embeddings.Reply.Create.Object,
            id: String?,
            usage: OpenRouterContracts1.Embeddings.Reply.Create.Usage?
        ) {
            self.data = data
            self.model = model
            self.object = object
            self.id = id
            self.usage = usage
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.EncodingFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "float": .float
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .float: "float"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrlValue: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .text(try OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") {
                    return .imageUrl(try OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_audio") { return .contentPartInputAudio(try OpenRouter.ContentPartInputAudio.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_video") { return .contentPartInputVideo(try OpenRouter.ContentPartInputVideo.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .contentPartInputFile(try OpenRouter.ContentPartInputFile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.coder.json(value)
                case .imageUrl(let value): try OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.coder.json(value)
                case .contentPartInputAudio(let value): try OpenRouter.ContentPartInputAudio.coder.json(value)
                case .contentPartInputVideo(let value): try OpenRouter.ContentPartInputVideo.coder.json(value)
                case .contentPartInputFile(let value): try OpenRouter.ContentPartInputFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.ImageUrlValue
        public let type: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.TypeValue

        public init(imageUrl: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.ImageUrlValue) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(
            imageUrl: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.ImageUrlValue,
            type: OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl.TypeValue
        ) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.Text)
        indirect case imageUrl(OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content.ImageUrl)
        indirect case contentPartInputAudio(OpenRouter.ContentPartInputAudio)
        indirect case contentPartInputVideo(OpenRouter.ContentPartInputVideo)
        indirect case contentPartInputFile(OpenRouter.ContentPartInputFile)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textLists(try JSON.Array(JSON.Array(String.coder)).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberLists(try JSON.Array(JSON.Array(Double.coder)).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList(try JSON.Array(OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .textLists(let value): try JSON.Array(JSON.Array(String.coder)).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .numberLists(let value): try JSON.Array(JSON.Array(Double.coder)).json(value)
                case .objectList(let value): try JSON.Array(OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content]

        public init(content: [OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList.Content]) {
            self.content = content
        }
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create {
    public enum EncodingFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case float
        case base64
        case other(String)
    }
}

extension OpenRouterContracts1.Embeddings.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case textLists([[String]])
        indirect case numberList([Double])
        indirect case numberLists([[Double]])
        indirect case objectList([OpenRouterContracts1.Embeddings.Request.Create.Input.ObjectList])
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Data.Embedding {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Data.Object {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Data {
    public enum Embedding: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embedding
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Object {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Embeddings.Reply.Create.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var fileTokens: Int64?
        public var imageTokens: Int64?
        public var textTokens: Int64?
        public var videoTokens: Int64?

        public init(audioTokens: Int64? = nil, fileTokens: Int64? = nil, imageTokens: Int64? = nil, textTokens: Int64? = nil, videoTokens: Int64? = nil) {
            self.audioTokens = audioTokens
            self.fileTokens = fileTokens
            self.imageTokens = imageTokens
            self.textTokens = textTokens
            self.videoTokens = videoTokens
        }
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var embedding: OpenRouterContracts1.Embeddings.Reply.Create.Data.Embedding
        public let object: OpenRouterContracts1.Embeddings.Reply.Create.Data.Object
        public var documentIndex: Int64?
        public var index: Int64?

        public init(embedding: OpenRouterContracts1.Embeddings.Reply.Create.Data.Embedding, documentIndex: Int64? = nil, index: Int64? = nil) {
            self.embedding = embedding
            self.documentIndex = documentIndex
            self.index = index
            self.object = .embedding
        }

        private init(embedding: OpenRouterContracts1.Embeddings.Reply.Create.Data.Embedding, object: OpenRouterContracts1.Embeddings.Reply.Create.Data.Object, documentIndex: Int64?, index: Int64?) {
            self.embedding = embedding
            self.object = object
            self.documentIndex = documentIndex
            self.index = index
        }
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension OpenRouterContracts1.Embeddings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var isByok: Bool?
        public var promptTokensDetails: OpenRouterContracts1.Embeddings.Reply.Create.Usage.PromptTokensDetails?

        public init(
            promptTokens: Int64,
            totalTokens: Int64,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            isByok: Bool? = nil,
            promptTokensDetails: OpenRouterContracts1.Embeddings.Reply.Create.Usage.PromptTokensDetails? = nil
        ) {
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.cost = cost
            self.costDetails = costDetails
            self.isByok = isByok
            self.promptTokensDetails = promptTokensDetails
        }
    }
}
