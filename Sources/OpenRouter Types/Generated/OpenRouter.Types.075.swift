public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    public enum BaseInputs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.BaseInputs.List])
        case other(JSON)
    }
}

extension OpenRouter.BaseInputs.List.Message.Content.List {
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

extension OpenRouter.BaseInputs.List.Message.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(OpenRouter.BaseInputs.List.Message.Content.List.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(OpenRouter.BaseInputs.List.Message.Content.List.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BaseInputs.List.Message.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case inputText(OpenRouter.InputText)
        indirect case inputImage(OpenRouter.InputImage)
        indirect case inputFile(OpenRouter.InputFile)
        indirect case inputAudio(OpenRouter.InputAudio)
        case other(JSON)
    }
}

extension OpenRouter.BaseInputs.List.Message.Phase {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("commentary")].contains(json) { return .commentary(try String.coder.parse(json: json)) }
                if json.isString && [.string("final_answer")].contains(json) { return .finalAnswer(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .commentary(let value): try String.coder.json(value)
                case .finalAnswer(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BaseInputs.List.Message.Role {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("user")].contains(json) { return .user(try String.coder.parse(json: json)) }
                if json.isString && [.string("system")].contains(json) { return .system(try String.coder.parse(json: json)) }
                if json.isString && [.string("assistant")].contains(json) { return .assistant(try String.coder.parse(json: json)) }
                if json.isString && [.string("developer")].contains(json) { return .developer(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try String.coder.json(value)
                case .system(let value): try String.coder.json(value)
                case .assistant(let value): try String.coder.json(value)
                case .developer(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BaseInputs.List.Message {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case list([OpenRouter.BaseInputs.List.Message.Content.List])
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenRouter.BaseInputs.List.Message {
    public enum Phase: Hashable, Sendable, JSON.Coded {
        indirect case commentary(String)
        indirect case finalAnswer(String)
        case other(JSON)
    }
}

extension OpenRouter.BaseInputs.List.Message {
    public enum Role: Hashable, Sendable, JSON.Coded {
        indirect case user(String)
        indirect case system(String)
        indirect case assistant(String)
        indirect case developer(String)
        case other(JSON)
    }
}

extension OpenRouter.BaseInputs.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("assistant") && json["type"] == .string("message") { return .outputMessage(try OpenRouter.OutputMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .openAiResponseFunctionToolCall(try OpenRouter.OpenAIResponseFunctionToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") { return .openAiResponseCustomToolCall(try OpenRouter.OpenAIResponseCustomToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch_call") { return .applyPatchCallItem(try OpenRouter.ApplyPatchCallItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call_output") {
                    return .openAiResponseFunctionToolCallOutput(try OpenRouter.OpenAIResponseFunctionToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("image_generation_call") { return .outputItemImageGenerationCall(try OpenRouter.OutputItemImageGenerationCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call_output") {
                    return .openAiResponseCustomToolCallOutput(try OpenRouter.OpenAIResponseCustomToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call_output") { return .applyPatchCallOutputItem(try OpenRouter.ApplyPatchCallOutputItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("configuration_update") { return .configurationUpdateItem(try OpenRouter.ConfigurationUpdateItem.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["id", "role", "content"]) { return .openAiResponseInputMessageItem(try OpenRouter.OpenAIResponseInputMessageItem.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["role", "content"]) { return .message(try OpenRouter.BaseInputs.List.Message.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .message(let value): try OpenRouter.BaseInputs.List.Message.coder.json(value)
                case .openAiResponseInputMessageItem(let value): try OpenRouter.OpenAIResponseInputMessageItem.coder.json(value)
                case .openAiResponseFunctionToolCallOutput(let value): try OpenRouter.OpenAIResponseFunctionToolCallOutput.coder.json(value)
                case .openAiResponseFunctionToolCall(let value): try OpenRouter.OpenAIResponseFunctionToolCall.coder.json(value)
                case .outputItemImageGenerationCall(let value): try OpenRouter.OutputItemImageGenerationCall.coder.json(value)
                case .outputMessage(let value): try OpenRouter.OutputMessage.coder.json(value)
                case .openAiResponseCustomToolCall(let value): try OpenRouter.OpenAIResponseCustomToolCall.coder.json(value)
                case .openAiResponseCustomToolCallOutput(let value): try OpenRouter.OpenAIResponseCustomToolCallOutput.coder.json(value)
                case .applyPatchCallItem(let value): try OpenRouter.ApplyPatchCallItem.coder.json(value)
                case .applyPatchCallOutputItem(let value): try OpenRouter.ApplyPatchCallOutputItem.coder.json(value)
                case .configurationUpdateItem(let value): try OpenRouter.ConfigurationUpdateItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BaseInputs.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.BaseInputs.List.Message.Content
        public var role: OpenRouter.BaseInputs.List.Message.Role
        public var phase: OpenRouter.BaseInputs.List.Message.Phase?
        public var type: String?

        public init(content: OpenRouter.BaseInputs.List.Message.Content, role: OpenRouter.BaseInputs.List.Message.Role, phase: OpenRouter.BaseInputs.List.Message.Phase? = nil, type: String? = nil) {
            self.content = content
            self.role = role
            self.phase = phase
            self.type = type
        }
    }
}

extension OpenRouter.BaseInputs {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.BaseInputs.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.BaseInputs.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.BaseInputs {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case message(OpenRouter.BaseInputs.List.Message)
        indirect case openAiResponseInputMessageItem(OpenRouter.OpenAIResponseInputMessageItem)
        indirect case openAiResponseFunctionToolCallOutput(OpenRouter.OpenAIResponseFunctionToolCallOutput)
        indirect case openAiResponseFunctionToolCall(OpenRouter.OpenAIResponseFunctionToolCall)
        indirect case outputItemImageGenerationCall(OpenRouter.OutputItemImageGenerationCall)
        indirect case outputMessage(OpenRouter.OutputMessage)
        indirect case openAiResponseCustomToolCall(OpenRouter.OpenAIResponseCustomToolCall)
        indirect case openAiResponseCustomToolCallOutput(OpenRouter.OpenAIResponseCustomToolCallOutput)
        indirect case applyPatchCallItem(OpenRouter.ApplyPatchCallItem)
        indirect case applyPatchCallOutputItem(OpenRouter.ApplyPatchCallOutputItem)
        indirect case configurationUpdateItem(OpenRouter.ConfigurationUpdateItem)
        case other(JSON)
    }
}
