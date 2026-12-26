public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponseInputMessageItem: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.OpenAIResponseInputMessageItem.Content]
        public var id: String
        public var role: OpenRouter.OpenAIResponseInputMessageItem.Role
        public var type: String?

        public init(content: [OpenRouter.OpenAIResponseInputMessageItem.Content], id: String, role: OpenRouter.OpenAIResponseInputMessageItem.Role, type: String? = nil) {
            self.content = content
            self.id = id
            self.role = role
            self.type = type
        }
    }
}

extension OpenRouter.OpenAIResponseInputMessageItem.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputText(try OpenRouter.InputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImage(try OpenRouter.InputImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFile(try OpenRouter.InputFile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try OpenRouter.InputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputText(let value): try OpenRouter.InputText.coder.json(value)
                case .inputImage(let value): try OpenRouter.InputImage.coder.json(value)
                case .inputFile(let value): try OpenRouter.InputFile.coder.json(value)
                case .inputAudio(let value): try OpenRouter.InputAudio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OpenAIResponseInputMessageItem.Role {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("user")].contains(json) { return .user(try String.coder.parse(json: json)) }
                if json.isString && [.string("system")].contains(json) { return .system(try String.coder.parse(json: json)) }
                if json.isString && [.string("developer")].contains(json) { return .developer(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try String.coder.json(value)
                case .system(let value): try String.coder.json(value)
                case .developer(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OpenAIResponseInputMessageItem {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case inputText(OpenRouter.InputText)
        indirect case inputImage(OpenRouter.InputImage)
        indirect case inputFile(OpenRouter.InputFile)
        indirect case inputAudio(OpenRouter.InputAudio)
        case other(JSON)
    }
}

extension OpenRouter.OpenAIResponseInputMessageItem {
    public enum Role: Hashable, Sendable, JSON.Coded {
        indirect case user(String)
        indirect case system(String)
        indirect case developer(String)
        case other(JSON)
    }
}
