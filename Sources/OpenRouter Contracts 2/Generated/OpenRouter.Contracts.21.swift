import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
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

extension OpenRouterContracts2.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: OpenRouterContracts2.Images.Jobs.Request.CreateHeaders,
                _ request: OpenRouterContracts2.Images.Jobs.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.ImageGenerationJobResponse
            func get(jobId: String) async throws(OpenRouter.Failure) -> OpenRouter.ImageGenerationJobResponse
        }
    }
}

extension OpenRouterContracts2.Images.Jobs: HTTP.Interface {}

extension OpenRouterContracts2.Images.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/images/jobs"
        HTTP.Header.record(OpenRouterContracts2.Images.Jobs.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts2.Images.Jobs.Request.Create.self)
    }
}

extension OpenRouterContracts2.Images.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/images/jobs"
        \.jobId
    }
}

extension OpenRouterContracts2.Images.Jobs {
    public enum Request {}
}

extension OpenRouterContracts2.Images.Jobs.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var aspectRatio: OpenRouterContracts2.Images.Jobs.Request.Create.AspectRatio?
        public var background: OpenRouterContracts2.Images.Jobs.Request.Create.Background?
        public var frameCount: Int64?
        public var frameDurationMs: Int64?
        public var imageEditDetails: [OpenRouter.ImageEditDetail]?
        public var inputReferences: [OpenRouter.ContentPartImage]?
        public var markup: OpenRouterContracts2.Images.Jobs.Request.Create.Markup?
        public var n: Int64?
        public var outputCompression: Int64?
        public var outputFormat: OpenRouterContracts2.Images.Jobs.Request.Create.OutputFormat?
        public var prompt: String?
        public var provider: OpenRouter.ImageGenerationProviderPreferences?
        public var quality: OpenRouterContracts2.Images.Jobs.Request.Create.Quality?
        public var resolution: OpenRouterContracts2.Images.Jobs.Request.Create.Resolution?
        public var responseFormat: OpenRouterContracts2.Images.Jobs.Request.Create.ResponseFormat?
        public var seed: Int64?
        public var sessionId: String?
        public var size: String?
        public var stream: Bool?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            model: String,
            aspectRatio: OpenRouterContracts2.Images.Jobs.Request.Create.AspectRatio? = nil,
            background: OpenRouterContracts2.Images.Jobs.Request.Create.Background? = nil,
            frameCount: Int64? = nil,
            frameDurationMs: Int64? = nil,
            imageEditDetails: [OpenRouter.ImageEditDetail]? = nil,
            inputReferences: [OpenRouter.ContentPartImage]? = nil,
            markup: OpenRouterContracts2.Images.Jobs.Request.Create.Markup? = nil,
            n: Int64? = nil,
            outputCompression: Int64? = nil,
            outputFormat: OpenRouterContracts2.Images.Jobs.Request.Create.OutputFormat? = nil,
            prompt: String? = nil,
            provider: OpenRouter.ImageGenerationProviderPreferences? = nil,
            quality: OpenRouterContracts2.Images.Jobs.Request.Create.Quality? = nil,
            resolution: OpenRouterContracts2.Images.Jobs.Request.Create.Resolution? = nil,
            responseFormat: OpenRouterContracts2.Images.Jobs.Request.Create.ResponseFormat? = nil,
            seed: Int64? = nil,
            sessionId: String? = nil,
            size: String? = nil,
            stream: Bool? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.aspectRatio = aspectRatio
            self.background = background
            self.frameCount = frameCount
            self.frameDurationMs = frameDurationMs
            self.imageEditDetails = imageEditDetails
            self.inputReferences = inputReferences
            self.markup = markup
            self.n = n
            self.outputCompression = outputCompression
            self.outputFormat = outputFormat
            self.prompt = prompt
            self.provider = provider
            self.quality = quality
            self.resolution = resolution
            self.responseFormat = responseFormat
            self.seed = seed
            self.sessionId = sessionId
            self.size = size
            self.stream = stream
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts2.Images.Jobs.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1:1": ._11
            case "1:2": ._12
            case "1:3": ._13
            case "1:4": ._14
            case "1:8": ._18
            case "2:1": ._21
            case "2:3": ._23
            case "3:1": ._31
            case "2.35:1": ._2351
            case "3:2": ._32
            case "3:4": ._34
            case "4:1": ._41
            case "4:3": ._43
            case "4:5": ._45
            case "5:2": ._52
            case "5:4": ._54
            case "5:7": ._57
            case "7:5": ._75
            case "8:1": ._81
            case "9:16": ._916
            case "16:9": ._169
            case "9:19.5": ._9195
            case "19.5:9": ._1959
            case "9:20": ._920
            case "20:9": ._209
            case "9:21": ._921
            case "21:9": ._219
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._11: "1:1"
        case ._12: "1:2"
        case ._13: "1:3"
        case ._14: "1:4"
        case ._18: "1:8"
        case ._21: "2:1"
        case ._23: "2:3"
        case ._31: "3:1"
        case ._2351: "2.35:1"
        case ._32: "3:2"
        case ._34: "3:4"
        case ._41: "4:1"
        case ._43: "4:3"
        case ._45: "4:5"
        case ._52: "5:2"
        case ._54: "5:4"
        case ._57: "5:7"
        case ._75: "7:5"
        case ._81: "8:1"
        case ._916: "9:16"
        case ._169: "16:9"
        case ._9195: "9:19.5"
        case ._1959: "19.5:9"
        case ._920: "9:20"
        case ._209: "20:9"
        case ._921: "9:21"
        case ._219: "21:9"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.Background {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "transparent": .transparent
            case "opaque": .opaque
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .transparent: "transparent"
        case .opaque: "opaque"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.Markup.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.Markup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.Markup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "jpeg": .jpeg
            case "webp": .webp
            case "svg": .svg
            case "gif": .gif
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .jpeg: "jpeg"
        case .webp: "webp"
        case .svg: "svg"
        case .gif: "gif"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "512": ._512
            case "768": ._768
            case "1K": ._1K
            case "1.5K": ._15K
            case "2K": ._2K
            case "2.5K": ._25K
            case "3.5K": ._35K
            case "4K": ._4K
            case "8K": ._8K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._512: "512"
        case ._768: "768"
        case ._1K: "1K"
        case ._15K: "1.5K"
        case ._2K: "2K"
        case ._25K: "2.5K"
        case ._35K: "3.5K"
        case ._4K: "4K"
        case ._8K: "8K"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create.ResponseFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "b64_json": .b64Json
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .b64Json: "b64_json"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _11
        case _12
        case _13
        case _14
        case _18
        case _21
        case _23
        case _31
        case _2351
        case _32
        case _34
        case _41
        case _43
        case _45
        case _52
        case _54
        case _57
        case _75
        case _81
        case _916
        case _169
        case _9195
        case _1959
        case _920
        case _209
        case _921
        case _219
        case auto
        case other(String)
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case transparent
        case opaque
        case other(String)
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Markup: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouterContracts2.Images.Jobs.Request.Create.Markup.ImageUrl
        public let type: OpenRouterContracts2.Images.Jobs.Request.Create.Markup.TypeValue

        public init(imageUrl: OpenRouterContracts2.Images.Jobs.Request.Create.Markup.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: OpenRouterContracts2.Images.Jobs.Request.Create.Markup.ImageUrl, type: OpenRouterContracts2.Images.Jobs.Request.Create.Markup.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case jpeg
        case webp
        case svg
        case gif
        case other(String)
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _512
        case _768
        case _1K
        case _15K
        case _2K
        case _25K
        case _35K
        case _4K
        case _8K
        case other(String)
    }
}

extension OpenRouterContracts2.Images.Jobs.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b64Json
        case url
        case other(String)
    }
}
