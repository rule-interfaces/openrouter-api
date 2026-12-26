public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolDetails: Hashable, Sendable, JSON.Coded {
        public var aliases: [OpenRouter.ServerToolInputName]
        public var docsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var engines: [OpenRouter.ServerToolEngine]
        public var id: String
        public var inputSchema: JSON
        public var name: String
        public var nativeSupport: OpenRouter.ServerToolDetails.NativeSupport
        public var parametersSchema: JSON
        public var status: OpenRouter.ServerToolDetails.Status
        public var summary: String
        public var supportedApiFormats: [OpenRouter.ServerToolDetails.SupportedApiFormats]
        public var toolDescription: String
        public var defaultEngine: String?
        public var fallbackEngine: String?
        public var outputSchema: JSON?

        public init(
            aliases: [OpenRouter.ServerToolInputName],
            docsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            engines: [OpenRouter.ServerToolEngine],
            id: String,
            inputSchema: JSON,
            name: String,
            nativeSupport: OpenRouter.ServerToolDetails.NativeSupport,
            parametersSchema: JSON,
            status: OpenRouter.ServerToolDetails.Status,
            summary: String,
            supportedApiFormats: [OpenRouter.ServerToolDetails.SupportedApiFormats],
            toolDescription: String,
            defaultEngine: String? = nil,
            fallbackEngine: String? = nil,
            outputSchema: JSON? = nil
        ) {
            self.aliases = aliases
            self.docsUrl = docsUrl
            self.engines = engines
            self.id = id
            self.inputSchema = inputSchema
            self.name = name
            self.nativeSupport = nativeSupport
            self.parametersSchema = parametersSchema
            self.status = status
            self.summary = summary
            self.supportedApiFormats = supportedApiFormats
            self.toolDescription = toolDescription
            self.defaultEngine = defaultEngine
            self.fallbackEngine = fallbackEngine
            self.outputSchema = outputSchema
        }
    }
}

extension OpenRouter.ServerToolDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deprecated": .deprecated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deprecated: "deprecated"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ServerToolDetails.SupportedApiFormats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "responses": .responses
            case "chat-completions": .chatCompletions
            case "anthropic-messages": .anthropicMessages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responses: "responses"
        case .chatCompletions: "chat-completions"
        case .anthropicMessages: "anthropic-messages"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ServerToolDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeSupport: Hashable, Sendable, JSON.Coded {
        public var endpointCount: Int64
        public var modelCount: Int64
        public var models: [OpenRouter.ServerToolNativeModel]

        public init(endpointCount: Int64, modelCount: Int64, models: [OpenRouter.ServerToolNativeModel]) {
            self.endpointCount = endpointCount
            self.modelCount = modelCount
            self.models = models
        }
    }
}

extension OpenRouter.ServerToolDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deprecated
        case other(String)
    }
}

extension OpenRouter.ServerToolDetails {
    public enum SupportedApiFormats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responses
        case chatCompletions
        case anthropicMessages
        case other(String)
    }
}
