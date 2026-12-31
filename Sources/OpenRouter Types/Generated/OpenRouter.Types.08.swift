public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    public enum ChatFunctionTool: Hashable, Sendable, JSON.Coded {
        indirect case function(OpenRouter.ChatFunctionTool.Function)
        indirect case advisorServerToolOpenRouter(OpenRouter.AdvisorServerToolOpenRouter)
        indirect case bashServerTool(OpenRouter.BashServerTool)
        indirect case datetimeServerTool(OpenRouter.DatetimeServerTool)
        indirect case filesServerTool(OpenRouter.FilesServerTool)
        indirect case fusionServerToolOpenRouter(OpenRouter.FusionServerToolOpenRouter)
        indirect case imageGenerationServerToolOpenRouter(OpenRouter.ImageGenerationServerToolOpenRouter)
        indirect case chatSearchModelsServerTool(OpenRouter.ChatSearchModelsServerTool)
        indirect case subagentServerToolOpenRouter(OpenRouter.SubagentServerToolOpenRouter)
        indirect case webFetchServerTool(OpenRouter.WebFetchServerTool)
        indirect case openRouterWebSearchServerTool(OpenRouter.OpenRouterWebSearchServerTool)
        indirect case chatWebSearchShorthand(OpenRouter.ChatWebSearchShorthand)
        indirect case chatDynamicServerTool(OpenRouter.ChatDynamicServerTool)
        case other(JSON)
    }
}

extension OpenRouter.ChatFunctionTool.Function.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFunctionTool.Function {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionValue: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var deferLoading: Bool?
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?

        public init(name: String, deferLoading: Bool? = nil, description: String? = nil, parameters: JSON? = nil, strict: Bool? = nil) {
            self.name = name
            self.deferLoading = deferLoading
            self.description = description
            self.parameters = parameters
            self.strict = strict
        }
    }
}

extension OpenRouter.ChatFunctionTool.Function {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenRouter.ChatFunctionTool {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .function(try OpenRouter.ChatFunctionTool.Function.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:advisor") { return .advisorServerToolOpenRouter(try OpenRouter.AdvisorServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:bash") { return .bashServerTool(try OpenRouter.BashServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:datetime") { return .datetimeServerTool(try OpenRouter.DatetimeServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:files") { return .filesServerTool(try OpenRouter.FilesServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:fusion") { return .fusionServerToolOpenRouter(try OpenRouter.FusionServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:image_generation") {
                    return .imageGenerationServerToolOpenRouter(try OpenRouter.ImageGenerationServerToolOpenRouter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:experimental__search_models") {
                    return .chatSearchModelsServerTool(try OpenRouter.ChatSearchModelsServerTool.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:subagent") { return .subagentServerToolOpenRouter(try OpenRouter.SubagentServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:web_fetch") { return .webFetchServerTool(try OpenRouter.WebFetchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:web_search") { return .openRouterWebSearchServerTool(try OpenRouter.OpenRouterWebSearchServerTool.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .chatWebSearchShorthand(try OpenRouter.ChatWebSearchShorthand.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenRouter.has(json, ["type"]) { return .chatDynamicServerTool(try OpenRouter.ChatDynamicServerTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .function(let value): try OpenRouter.ChatFunctionTool.Function.coder.json(value)
                case .advisorServerToolOpenRouter(let value): try OpenRouter.AdvisorServerToolOpenRouter.coder.json(value)
                case .bashServerTool(let value): try OpenRouter.BashServerTool.coder.json(value)
                case .datetimeServerTool(let value): try OpenRouter.DatetimeServerTool.coder.json(value)
                case .filesServerTool(let value): try OpenRouter.FilesServerTool.coder.json(value)
                case .fusionServerToolOpenRouter(let value): try OpenRouter.FusionServerToolOpenRouter.coder.json(value)
                case .imageGenerationServerToolOpenRouter(let value): try OpenRouter.ImageGenerationServerToolOpenRouter.coder.json(value)
                case .chatSearchModelsServerTool(let value): try OpenRouter.ChatSearchModelsServerTool.coder.json(value)
                case .subagentServerToolOpenRouter(let value): try OpenRouter.SubagentServerToolOpenRouter.coder.json(value)
                case .webFetchServerTool(let value): try OpenRouter.WebFetchServerTool.coder.json(value)
                case .openRouterWebSearchServerTool(let value): try OpenRouter.OpenRouterWebSearchServerTool.coder.json(value)
                case .chatWebSearchShorthand(let value): try OpenRouter.ChatWebSearchShorthand.coder.json(value)
                case .chatDynamicServerTool(let value): try OpenRouter.ChatDynamicServerTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ChatFunctionTool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var function: OpenRouter.ChatFunctionTool.Function.FunctionValue
        public let type: OpenRouter.ChatFunctionTool.Function.TypeValue
        public var cacheControl: OpenRouter.ChatContentCacheControl?
        public var deferLoading: Bool?

        public init(function: OpenRouter.ChatFunctionTool.Function.FunctionValue, cacheControl: OpenRouter.ChatContentCacheControl? = nil, deferLoading: Bool? = nil) {
            self.function = function
            self.cacheControl = cacheControl
            self.deferLoading = deferLoading
            self.type = .function
        }

        private init(
            function: OpenRouter.ChatFunctionTool.Function.FunctionValue,
            type: OpenRouter.ChatFunctionTool.Function.TypeValue,
            cacheControl: OpenRouter.ChatContentCacheControl?,
            deferLoading: Bool?
        ) {
            self.function = function
            self.type = type
            self.cacheControl = cacheControl
            self.deferLoading = deferLoading
        }
    }
}
