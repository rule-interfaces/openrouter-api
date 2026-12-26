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
    public struct ServerTool: Hashable, Sendable, JSON.Coded {
        public var aliases: [OpenRouter.ServerToolInputName]
        public var docsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var engines: [OpenRouter.ServerToolEngine]
        public var id: String
        public var inputSchema: JSON
        public var name: String
        public var nativeSupport: OpenRouter.ServerToolNativeSupport
        public var parametersSchema: JSON
        public var status: OpenRouter.ServerTool.Status
        public var summary: String
        public var supportedApiFormats: [OpenRouter.ServerTool.SupportedApiFormats]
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
            nativeSupport: OpenRouter.ServerToolNativeSupport,
            parametersSchema: JSON,
            status: OpenRouter.ServerTool.Status,
            summary: String,
            supportedApiFormats: [OpenRouter.ServerTool.SupportedApiFormats],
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

extension OpenRouter.ServerTool.Status {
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

extension OpenRouter.ServerTool.SupportedApiFormats {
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

extension OpenRouter.ServerTool {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deprecated
        case other(String)
    }
}

extension OpenRouter.ServerTool {
    public enum SupportedApiFormats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responses
        case chatCompletions
        case anthropicMessages
        case other(String)
    }
}
