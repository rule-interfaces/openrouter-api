public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum OpenAIResponsesToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case none(String)
        indirect case required(String)
        indirect case function(OpenRouter.OpenAIResponsesToolChoice.Function)
        indirect case object(OpenRouter.OpenAIResponsesToolChoice.Object)
        indirect case toolChoiceAllowed(OpenRouter.ToolChoiceAllowed)
        indirect case applyPatch(OpenRouter.OpenAIResponsesToolChoice.ApplyPatch)
        indirect case shell(OpenRouter.OpenAIResponsesToolChoice.Shell)
        indirect case toolChoiceMcp(OpenRouter.ToolChoiceMcp)
        indirect case toolChoiceCustom(OpenRouter.ToolChoiceCustom)
        case other(JSON)
    }
}

extension OpenRouter.OpenAIResponsesToolChoice.Function.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIResponsesToolChoice.Function {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenRouter.OpenAIResponsesToolChoice.Object.TypeValue {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("web_search_preview_2025_03_11")].contains(json) { return .webSearchPreview20250311(try String.coder.parse(json: json)) }
                if json.isString && [.string("web_search_preview")].contains(json) { return .webSearchPreview(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webSearchPreview20250311(let value): try String.coder.json(value)
                case .webSearchPreview(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OpenAIResponsesToolChoice.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case webSearchPreview20250311(String)
        indirect case webSearchPreview(String)
        case other(JSON)
    }
}

extension OpenRouter.OpenAIResponsesToolChoice.ApplyPatch.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIResponsesToolChoice.ApplyPatch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}

extension OpenRouter.OpenAIResponsesToolChoice.Shell.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIResponsesToolChoice.Shell {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shell
    }
}

extension OpenRouter.OpenAIResponsesToolChoice {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowed_tools") { return .toolChoiceAllowed(try OpenRouter.ToolChoiceAllowed.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .function(try OpenRouter.OpenAIResponsesToolChoice.Function.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .toolChoiceMcp(try OpenRouter.ToolChoiceMcp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .toolChoiceCustom(try OpenRouter.ToolChoiceCustom.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch") { return .applyPatch(try OpenRouter.OpenAIResponsesToolChoice.ApplyPatch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell") { return .shell(try OpenRouter.OpenAIResponsesToolChoice.Shell.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type"]) { return .object(try OpenRouter.OpenAIResponsesToolChoice.Object.coder.parse(json: json)) }
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isString && [.string("none")].contains(json) { return .none(try String.coder.parse(json: json)) }
                if json.isString && [.string("required")].contains(json) { return .required(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .none(let value): try String.coder.json(value)
                case .required(let value): try String.coder.json(value)
                case .function(let value): try OpenRouter.OpenAIResponsesToolChoice.Function.coder.json(value)
                case .object(let value): try OpenRouter.OpenAIResponsesToolChoice.Object.coder.json(value)
                case .toolChoiceAllowed(let value): try OpenRouter.ToolChoiceAllowed.coder.json(value)
                case .applyPatch(let value): try OpenRouter.OpenAIResponsesToolChoice.ApplyPatch.coder.json(value)
                case .shell(let value): try OpenRouter.OpenAIResponsesToolChoice.Shell.coder.json(value)
                case .toolChoiceMcp(let value): try OpenRouter.ToolChoiceMcp.coder.json(value)
                case .toolChoiceCustom(let value): try OpenRouter.ToolChoiceCustom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OpenAIResponsesToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.OpenAIResponsesToolChoice.Function.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .function
        }

        private init(name: String, type: OpenRouter.OpenAIResponsesToolChoice.Function.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension OpenRouter.OpenAIResponsesToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: OpenRouter.OpenAIResponsesToolChoice.Object.TypeValue

        public init(type: OpenRouter.OpenAIResponsesToolChoice.Object.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.OpenAIResponsesToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatch: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.OpenAIResponsesToolChoice.ApplyPatch.TypeValue

        public init() {
            self.type = .applyPatch
        }

        private init(type: OpenRouter.OpenAIResponsesToolChoice.ApplyPatch.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.OpenAIResponsesToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shell: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.OpenAIResponsesToolChoice.Shell.TypeValue

        public init() {
            self.type = .shell
        }

        private init(type: OpenRouter.OpenAIResponsesToolChoice.Shell.TypeValue) {
            self.type = type
        }
    }
}
