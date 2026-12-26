public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredPromptTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var variables: [String: OpenRouter.StoredPromptTemplate.Variables]?

        public init(id: String, variables: [String: OpenRouter.StoredPromptTemplate.Variables]? = nil) {
            self.id = id
            self.variables = variables
        }
    }
}

extension OpenRouter.StoredPromptTemplate.Variables {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputText(try OpenRouter.InputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImage(try OpenRouter.InputImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFile(try OpenRouter.InputFile.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .inputText(let value): try OpenRouter.InputText.coder.json(value)
                case .inputImage(let value): try OpenRouter.InputImage.coder.json(value)
                case .inputFile(let value): try OpenRouter.InputFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.StoredPromptTemplate {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inputText(OpenRouter.InputText)
        indirect case inputImage(OpenRouter.InputImage)
        indirect case inputFile(OpenRouter.InputFile)
        case other(JSON)
    }
}
