public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponseFunctionToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var output: OpenRouter.OpenAIResponseFunctionToolCallOutput.Output
        public let type: OpenRouter.OpenAIResponseFunctionToolCallOutput.TypeValue
        public var id: String?
        public var status: OpenRouter.OpenAIResponseFunctionToolCallOutput.Status?

        public init(callId: String, output: OpenRouter.OpenAIResponseFunctionToolCallOutput.Output, id: String? = nil, status: OpenRouter.OpenAIResponseFunctionToolCallOutput.Status? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            callId: String,
            output: OpenRouter.OpenAIResponseFunctionToolCallOutput.Output,
            type: OpenRouter.OpenAIResponseFunctionToolCallOutput.TypeValue,
            id: String?,
            status: OpenRouter.OpenAIResponseFunctionToolCallOutput.Status?
        ) {
            self.callId = callId
            self.output = output
            self.type = type
            self.id = id
            self.status = status
        }
    }
}

extension OpenRouter.OpenAIResponseFunctionToolCallOutput.Output.List {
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

extension OpenRouter.OpenAIResponseFunctionToolCallOutput.Output {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.OpenAIResponseFunctionToolCallOutput.Output.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.OpenAIResponseFunctionToolCallOutput.Output.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OpenAIResponseFunctionToolCallOutput.Output {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case inputText(OpenRouter.InputText)
        indirect case inputImage(OpenRouter.InputImage)
        indirect case inputFile(OpenRouter.InputFile)
        case other(JSON)
    }
}

extension OpenRouter.OpenAIResponseFunctionToolCallOutput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenAIResponseFunctionToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIResponseFunctionToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.OpenAIResponseFunctionToolCallOutput.Output.List])
        case other(JSON)
    }
}

extension OpenRouter.OpenAIResponseFunctionToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OpenAIResponseFunctionToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}
