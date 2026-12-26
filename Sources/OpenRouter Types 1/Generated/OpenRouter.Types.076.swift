public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.CustomTool.TypeValue
        public var async: Bool?
        public var deferLoading: Bool?
        public var description: String?
        public var format: OpenRouter.CustomTool.Format?

        public init(name: String, async: Bool? = nil, deferLoading: Bool? = nil, description: String? = nil, format: OpenRouter.CustomTool.Format? = nil) {
            self.name = name
            self.async = async
            self.deferLoading = deferLoading
            self.description = description
            self.format = format
            self.type = .custom
        }

        private init(name: String, type: OpenRouter.CustomTool.TypeValue, async: Bool?, deferLoading: Bool?, description: String?, format: OpenRouter.CustomTool.Format?) {
            self.name = name
            self.type = type
            self.async = async
            self.deferLoading = deferLoading
            self.description = description
            self.format = format
        }
    }
}

extension OpenRouter.CustomTool.Format.Text.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CustomTool.Format.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenRouter.CustomTool.Format.Grammar.Syntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lark": .lark
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lark: "lark"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension OpenRouter.CustomTool.Format.Grammar.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CustomTool.Format.Grammar {
    public enum Syntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lark
        case regex
        case other(String)
    }
}

extension OpenRouter.CustomTool.Format.Grammar {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grammar
    }
}

extension OpenRouter.CustomTool.Format {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("grammar") { return .grammar(try OpenRouter.CustomTool.Format.Grammar.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .text(try OpenRouter.CustomTool.Format.Text.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try OpenRouter.CustomTool.Format.Text.coder.json(value)
                case .grammar(let value): try OpenRouter.CustomTool.Format.Grammar.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.CustomTool.Format {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.CustomTool.Format.Text.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenRouter.CustomTool.Format.Text.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.CustomTool.Format {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grammar: Hashable, Sendable, JSON.Coded {
        public var definition: String
        public var syntax: OpenRouter.CustomTool.Format.Grammar.Syntax
        public let type: OpenRouter.CustomTool.Format.Grammar.TypeValue

        public init(definition: String, syntax: OpenRouter.CustomTool.Format.Grammar.Syntax) {
            self.definition = definition
            self.syntax = syntax
            self.type = .grammar
        }

        private init(definition: String, syntax: OpenRouter.CustomTool.Format.Grammar.Syntax, type: OpenRouter.CustomTool.Format.Grammar.TypeValue) {
            self.definition = definition
            self.syntax = syntax
            self.type = type
        }
    }
}

extension OpenRouter.CustomTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CustomTool {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case text(OpenRouter.CustomTool.Format.Text)
        indirect case grammar(OpenRouter.CustomTool.Format.Grammar)
        case other(JSON)
    }
}

extension OpenRouter.CustomTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
