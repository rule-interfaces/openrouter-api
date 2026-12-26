public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    public enum AnthropicToolUnion: Hashable, Sendable, JSON.Coded {
        indirect case custom(OpenRouter.AnthropicToolUnion.Custom)
        indirect case bash20250124(OpenRouter.AnthropicToolUnion.Bash20250124)
        indirect case textEditor20250124(OpenRouter.AnthropicToolUnion.TextEditor20250124)
        indirect case webSearch20250305(OpenRouter.AnthropicToolUnion.WebSearch20250305)
        indirect case webSearch20260209(OpenRouter.AnthropicToolUnion.WebSearch20260209)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicToolUnion.Custom.InputSchema.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.Custom.InputSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}

extension OpenRouter.AnthropicToolUnion.Custom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputSchema: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicToolUnion.Custom.InputSchema.TypeValue
        public var properties: JSON?
        public var required: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(properties: JSON? = nil, required: [String]? = nil, additional: [String: JSON] = [:]) {
            self.properties = properties
            self.required = required
            self.additional = additional
            self.type = .object
        }

        private init(type: OpenRouter.AnthropicToolUnion.Custom.InputSchema.TypeValue, properties: JSON?, required: [String]?, additional: [String: JSON]) {
            self.type = type
            self.properties = properties
            self.required = required
            self.additional = additional
        }
    }
}

extension OpenRouter.AnthropicToolUnion.Bash20250124.Name {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.Bash20250124.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.Bash20250124 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bash
    }
}

extension OpenRouter.AnthropicToolUnion.Bash20250124 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bash20250124 = "bash_20250124"
    }
}

extension OpenRouter.AnthropicToolUnion.TextEditor20250124.Name {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.TextEditor20250124.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.TextEditor20250124 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strReplaceEditor = "str_replace_editor"
    }
}

extension OpenRouter.AnthropicToolUnion.TextEditor20250124 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textEditor20250124 = "text_editor_20250124"
    }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20250305.Name {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20250305.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20250305 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20250305 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch20250305 = "web_search_20250305"
    }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20260209.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "code_execution_20250825": .codeExecution20250825
            case "code_execution_20260120": .codeExecution20260120
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .codeExecution20250825: "code_execution_20250825"
        case .codeExecution20260120: "code_execution_20260120"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20260209.Name {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20260209.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20260209 {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case codeExecution20250825
        case codeExecution20260120
        case other(String)
    }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20260209 {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenRouter.AnthropicToolUnion.WebSearch20260209 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch20260209 = "web_search_20260209"
    }
}

extension OpenRouter.AnthropicToolUnion {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["name"] == .string("bash") && json["type"] == .string("bash_20250124") {
                    return .bash20250124(try OpenRouter.AnthropicToolUnion.Bash20250124.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("str_replace_editor") && json["type"] == .string("text_editor_20250124") {
                    return .textEditor20250124(try OpenRouter.AnthropicToolUnion.TextEditor20250124.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("web_search") && json["type"] == .string("web_search_20250305") {
                    return .webSearch20250305(try OpenRouter.AnthropicToolUnion.WebSearch20250305.coder.parse(json: json))
                }
                if json.isObject && json["name"] == .string("web_search") && json["type"] == .string("web_search_20260209") {
                    return .webSearch20260209(try OpenRouter.AnthropicToolUnion.WebSearch20260209.coder.parse(json: json))
                }
                if json.isObject && OpenRouter.has(json, ["name", "input_schema"]) { return .custom(try OpenRouter.AnthropicToolUnion.Custom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .custom(let value): try OpenRouter.AnthropicToolUnion.Custom.coder.json(value)
                case .bash20250124(let value): try OpenRouter.AnthropicToolUnion.Bash20250124.coder.json(value)
                case .textEditor20250124(let value): try OpenRouter.AnthropicToolUnion.TextEditor20250124.coder.json(value)
                case .webSearch20250305(let value): try OpenRouter.AnthropicToolUnion.WebSearch20250305.coder.json(value)
                case .webSearch20260209(let value): try OpenRouter.AnthropicToolUnion.WebSearch20260209.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AnthropicToolUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var inputSchema: OpenRouter.AnthropicToolUnion.Custom.InputSchema
        public var name: String
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var deferLoading: Bool?
        public var description: String?
        public var strict: Bool?
        public var type: String?

        public init(
            inputSchema: OpenRouter.AnthropicToolUnion.Custom.InputSchema,
            name: String,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            deferLoading: Bool? = nil,
            description: String? = nil,
            strict: Bool? = nil,
            type: String? = nil
        ) {
            self.inputSchema = inputSchema
            self.name = name
            self.cacheControl = cacheControl
            self.deferLoading = deferLoading
            self.description = description
            self.strict = strict
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicToolUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bash20250124: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouter.AnthropicToolUnion.Bash20250124.Name
        public let type: OpenRouter.AnthropicToolUnion.Bash20250124.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.cacheControl = cacheControl
            self.name = .bash
            self.type = .bash20250124
        }

        private init(name: OpenRouter.AnthropicToolUnion.Bash20250124.Name, type: OpenRouter.AnthropicToolUnion.Bash20250124.TypeValue, cacheControl: OpenRouter.AnthropicCacheControlDirective?) {
            self.name = name
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouter.AnthropicToolUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextEditor20250124: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouter.AnthropicToolUnion.TextEditor20250124.Name
        public let type: OpenRouter.AnthropicToolUnion.TextEditor20250124.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.cacheControl = cacheControl
            self.name = .strReplaceEditor
            self.type = .textEditor20250124
        }

        private init(
            name: OpenRouter.AnthropicToolUnion.TextEditor20250124.Name,
            type: OpenRouter.AnthropicToolUnion.TextEditor20250124.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?
        ) {
            self.name = name
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouter.AnthropicToolUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearch20250305: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouter.AnthropicToolUnion.WebSearch20250305.Name
        public let type: OpenRouter.AnthropicToolUnion.WebSearch20250305.TypeValue
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var maxUses: Int64?
        public var userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?

        public init(
            allowedDomains: [String]? = nil,
            blockedDomains: [String]? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            maxUses: Int64? = nil,
            userLocation: OpenRouter.AnthropicWebSearchToolUserLocation? = nil
        ) {
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.cacheControl = cacheControl
            self.maxUses = maxUses
            self.userLocation = userLocation
            self.name = .webSearch
            self.type = .webSearch20250305
        }

        private init(
            name: OpenRouter.AnthropicToolUnion.WebSearch20250305.Name,
            type: OpenRouter.AnthropicToolUnion.WebSearch20250305.TypeValue,
            allowedDomains: [String]?,
            blockedDomains: [String]?,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            maxUses: Int64?,
            userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?
        ) {
            self.name = name
            self.type = type
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.cacheControl = cacheControl
            self.maxUses = maxUses
            self.userLocation = userLocation
        }
    }
}

extension OpenRouter.AnthropicToolUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearch20260209: Hashable, Sendable, JSON.Coded {
        public let name: OpenRouter.AnthropicToolUnion.WebSearch20260209.Name
        public let type: OpenRouter.AnthropicToolUnion.WebSearch20260209.TypeValue
        public var allowedCallers: [OpenRouter.AnthropicToolUnion.WebSearch20260209.AllowedCallers]?
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var maxUses: Int64?
        public var userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?

        public init(
            allowedCallers: [OpenRouter.AnthropicToolUnion.WebSearch20260209.AllowedCallers]? = nil,
            allowedDomains: [String]? = nil,
            blockedDomains: [String]? = nil,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            maxUses: Int64? = nil,
            userLocation: OpenRouter.AnthropicWebSearchToolUserLocation? = nil
        ) {
            self.allowedCallers = allowedCallers
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.cacheControl = cacheControl
            self.maxUses = maxUses
            self.userLocation = userLocation
            self.name = .webSearch
            self.type = .webSearch20260209
        }

        private init(
            name: OpenRouter.AnthropicToolUnion.WebSearch20260209.Name,
            type: OpenRouter.AnthropicToolUnion.WebSearch20260209.TypeValue,
            allowedCallers: [OpenRouter.AnthropicToolUnion.WebSearch20260209.AllowedCallers]?,
            allowedDomains: [String]?,
            blockedDomains: [String]?,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            maxUses: Int64?,
            userLocation: OpenRouter.AnthropicWebSearchToolUserLocation?
        ) {
            self.name = name
            self.type = type
            self.allowedCallers = allowedCallers
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.cacheControl = cacheControl
            self.maxUses = maxUses
            self.userLocation = userLocation
        }
    }
}
