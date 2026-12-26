public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponseCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var output: OpenRouter.OpenAIResponseCustomToolCallOutput.Output
        public let type: OpenRouter.OpenAIResponseCustomToolCallOutput.TypeValue
        public var id: String?

        public init(callId: String, output: OpenRouter.OpenAIResponseCustomToolCallOutput.Output, id: String? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.type = .customToolCallOutput
        }

        private init(callId: String, output: OpenRouter.OpenAIResponseCustomToolCallOutput.Output, type: OpenRouter.OpenAIResponseCustomToolCallOutput.TypeValue, id: String?) {
            self.callId = callId
            self.output = output
            self.type = type
            self.id = id
        }
    }
}

extension OpenRouter.OpenAIResponseCustomToolCallOutput.Output.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputText(try OpenRouter.InputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImage(try OpenRouter.InputImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFile(try OpenRouter.InputFile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputText(let value): try OpenRouter.InputText.coder.json(value)
                case .inputImage(let value): try OpenRouter.InputImage.coder.json(value)
                case .inputFile(let value): try OpenRouter.InputFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OpenAIResponseCustomToolCallOutput.Output {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.OpenAIResponseCustomToolCallOutput.Output.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.OpenAIResponseCustomToolCallOutput.Output.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OpenAIResponseCustomToolCallOutput.Output {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case inputText(OpenRouter.InputText)
        indirect case inputImage(OpenRouter.InputImage)
        indirect case inputFile(OpenRouter.InputFile)
        case other(JSON)
    }
}

extension OpenRouter.OpenAIResponseCustomToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIResponseCustomToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.OpenAIResponseCustomToolCallOutput.Output.List])
        case other(JSON)
    }
}

extension OpenRouter.OpenAIResponseCustomToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}
